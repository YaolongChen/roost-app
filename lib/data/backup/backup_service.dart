import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:drift/drift.dart';
import 'package:roost/data/backup/backup_mappers.dart';
import 'package:roost/data/backup/backup_models.dart';
import 'package:roost/data/database/app_database.dart';
import 'package:roost/data/media/media_file_store.dart';

/// 备份 ZIP 里清单的固定条目名。
const backupManifestEntryName = 'backup.json';

/// 导入方式：整体覆盖或合并。
enum BackupImportMode { replaceAll, merge }

/// 导入失败的原因分类，界面据此给出可读的提示。
enum BackupImportErrorKind {
  corruptedZip,
  missingManifest,
  invalidManifest,
  unsupportedVersion,
  invalidEntryName,
  invalidData,
  missingMedia,
}

/// 导入包无法读取或校验不通过。抛出它时还没有改动任何数据。
class BackupImportException implements Exception {
  const BackupImportException(
    this.kind, {
    this.detail,
    this.foundVersion,
    this.entryName,
  });

  final BackupImportErrorKind kind;
  final String? detail;
  final int? foundVersion;
  final String? entryName;

  @override
  String toString() =>
      'BackupImportException(${kind.name}${detail == null ? '' : ': $detail'})';
}

/// 导出失败：媒体文件缺失、路径不合法或打包失败。
class BackupExportException implements Exception {
  const BackupExportException(this.detail);

  final String detail;

  @override
  String toString() => 'BackupExportException: $detail';
}

/// 解码并校验过的导入包：清单数据加上 ZIP 里的媒体文件字节。
class BackupPackage {
  const BackupPackage({required this.payload, required this.mediaFiles});

  final BackupPayload payload;

  /// ZIP 里按相对路径索引的媒体文件字节（已校验过条目名安全）。
  final Map<String, Uint8List> mediaFiles;

  /// 清单里实际引用到的媒体相对路径：原文件与缩略图。
  Set<String> get referencedMediaPaths => {
    for (final item in payload.media) ...[
      item.relativePath,
      if (item.thumbnailRelativePath != null) item.thumbnailRelativePath!,
    ],
  };
}

/// 合并导入前提示的覆盖数量。
class BackupMergePreview {
  const BackupMergePreview({
    required this.overwrittenListingCount,
    required this.overwrittenMediaCount,
  });

  final int overwrittenListingCount;
  final int overwrittenMediaCount;
}

/// 导出与导入一个 Roost 备份 ZIP。
///
/// 导出读 9 张表和全部媒体文件；导入先完整解码并校验，再在一个数据库事务里
/// 写入全部行，最后写媒体文件。
class BackupService {
  BackupService(this._db, this._mediaFileStore);

  final AppDatabase _db;
  final MediaFileStore _mediaFileStore;

  /// 导出全部数据与媒体文件，返回 ZIP 字节。
  Future<Uint8List> exportZip() async {
    final payload = await _readPayload();
    final archive = Archive();
    archive.add(
      ArchiveFile.string(backupManifestEntryName, jsonEncode(payload.toJson())),
    );

    final paths = <String>{
      for (final item in payload.media) ...[
        item.relativePath,
        if (item.thumbnailRelativePath != null) item.thumbnailRelativePath!,
      ],
    }.toList()..sort();
    for (final path in paths) {
      if (!_isSafeBackupMediaPath(path)) {
        throw BackupExportException('媒体路径不合法：$path');
      }
      final Uint8List bytes;
      try {
        bytes = await _mediaFileStore.readBytes(path);
      } on FileSystemException {
        throw BackupExportException('媒体文件缺失或无法读取：$path');
      } on ArgumentError {
        throw BackupExportException('媒体路径不合法：$path');
      }
      archive.add(ArchiveFile.bytes(path, bytes));
    }

    try {
      return ZipEncoder().encodeBytes(archive);
    } catch (error) {
      throw BackupExportException('打包备份失败：$error');
    }
  }

  /// 解码并校验 ZIP：版本不兼容、损坏、缺清单、非法路径、引用缺失等都在这里拒绝。
  BackupPackage decodeZip(Uint8List zipBytes) {
    final Archive archive;
    try {
      archive = ZipDecoder().decodeBytes(zipBytes, verify: true);
    } catch (error) {
      throw BackupImportException(
        BackupImportErrorKind.corruptedZip,
        detail: '$error',
      );
    }

    ArchiveFile? manifestFile;
    final mediaFiles = <String, Uint8List>{};
    try {
      for (final file in archive.files) {
        final name = file.name;
        if (file.isDirectory) {
          if (_isSafeZipDirectoryName(name)) {
            continue;
          }
          throw BackupImportException(
            BackupImportErrorKind.invalidEntryName,
            entryName: name,
          );
        }
        if (name == backupManifestEntryName) {
          if (manifestFile != null) {
            throw const BackupImportException(
              BackupImportErrorKind.invalidManifest,
              detail: '备份清单重复',
            );
          }
          final bytes = file.readBytes();
          if (bytes == null) {
            throw const BackupImportException(
              BackupImportErrorKind.invalidManifest,
            );
          }
          manifestFile = ArchiveFile.bytes(name, bytes);
          continue;
        }
        if (!_isSafeBackupMediaPath(name)) {
          throw BackupImportException(
            BackupImportErrorKind.invalidEntryName,
            entryName: name,
          );
        }
        final bytes = file.readBytes();
        if (bytes == null) {
          throw BackupImportException(
            BackupImportErrorKind.corruptedZip,
            detail: '无法读取条目：$name',
          );
        }
        mediaFiles[name] = bytes;
      }
    } on BackupImportException {
      rethrow;
    } catch (error) {
      throw BackupImportException(
        BackupImportErrorKind.corruptedZip,
        detail: '$error',
      );
    }

    if (manifestFile == null) {
      throw const BackupImportException(BackupImportErrorKind.missingManifest);
    }

    final Object? decoded;
    try {
      decoded = jsonDecode(utf8.decode(manifestFile.readBytes() ?? const []));
    } catch (error) {
      throw BackupImportException(
        BackupImportErrorKind.invalidManifest,
        detail: '$error',
      );
    }
    if (decoded is! Map<String, dynamic>) {
      throw const BackupImportException(
        BackupImportErrorKind.invalidManifest,
        detail: '备份清单不是 JSON 对象',
      );
    }

    final version = decoded['formatVersion'];
    if (version is! int) {
      throw const BackupImportException(
        BackupImportErrorKind.invalidManifest,
        detail: '备份清单缺少版本号',
      );
    }
    if (version != backupFormatVersion) {
      throw BackupImportException(
        BackupImportErrorKind.unsupportedVersion,
        foundVersion: version,
        detail: '不支持的备份版本：$version',
      );
    }

    final BackupPayload payload;
    try {
      payload = BackupPayload.fromJson(decoded);
    } catch (error) {
      throw BackupImportException(
        BackupImportErrorKind.invalidData,
        detail: '$error',
      );
    }

    final package = BackupPackage(payload: payload, mediaFiles: mediaFiles);
    _validatePackage(package);
    return package;
  }

  /// 合并导入前统计会被覆盖多少条：现有房源/媒体 id 与导入包 id 的交集。
  ///
  /// 被覆盖房源的旧子记录（包括未出现在导入包里的旧媒体行）随房源一起替换，
  /// 不额外计入媒体覆盖数。
  Future<BackupMergePreview> previewMerge(BackupPackage package) async {
    _validatePackage(package);
    final existingListingIds = {
      for (final row in await _db.select(_db.listings).get()) row.id,
    };
    final existingMediaIds = {
      for (final row in await _db.select(_db.mediaItems).get()) row.id,
    };
    return BackupMergePreview(
      overwrittenListingCount: package.payload.listings
          .where((item) => existingListingIds.contains(item.id))
          .length,
      overwrittenMediaCount: package.payload.media
          .where((item) => existingMediaIds.contains(item.id))
          .length,
    );
  }

  /// 执行导入。调用前应先通过 [decodeZip] 得到校验过的 [package]。
  Future<void> importPackage(
    BackupPackage package, {
    required BackupImportMode mode,
  }) async {
    _validatePackage(package);
    switch (mode) {
      case BackupImportMode.replaceAll:
        await _importReplaceAll(package);
      case BackupImportMode.merge:
        await _importMerge(package);
    }
  }

  Future<BackupPayload> _readPayload() async {
    final listings = await (_db.select(
      _db.listings,
    )..orderBy([(table) => OrderingTerm.asc(table.id)])).get();
    final extraFees = await (_db.select(
      _db.listingExtraFees,
    )..orderBy([(table) => OrderingTerm.asc(table.id)])).get();
    final sources = await (_db.select(
      _db.listingSources,
    )..orderBy([(table) => OrderingTerm.asc(table.id)])).get();
    final appliances = await (_db.select(
      _db.listingAppliances,
    )..orderBy([(table) => OrderingTerm.asc(table.id)])).get();
    final pros = await (_db.select(
      _db.listingPros,
    )..orderBy([(table) => OrderingTerm.asc(table.id)])).get();
    final cons = await (_db.select(
      _db.listingCons,
    )..orderBy([(table) => OrderingTerm.asc(table.id)])).get();
    final media = await (_db.select(
      _db.mediaItems,
    )..orderBy([(table) => OrderingTerm.asc(table.id)])).get();
    final groups = await (_db.select(
      _db.groups,
    )..orderBy([(table) => OrderingTerm.asc(table.id)])).get();
    final listingGroups = await (_db.select(
      _db.listingGroups,
    )..orderBy([(table) => OrderingTerm.asc(table.id)])).get();

    return BackupPayload(
      formatVersion: backupFormatVersion,
      exportedAt: DateTime.now(),
      listings: [for (final row in listings) row.toBackup()],
      extraFees: [for (final row in extraFees) row.toBackup()],
      sources: [for (final row in sources) row.toBackup()],
      appliances: [for (final row in appliances) row.toBackup()],
      pros: [for (final row in pros) row.toBackup()],
      cons: [for (final row in cons) row.toBackup()],
      media: [for (final row in media) row.toBackup()],
      groups: [for (final row in groups) row.toBackup()],
      listingGroups: [for (final row in listingGroups) row.toBackup()],
    );
  }

  void _validatePackage(BackupPackage package) {
    final payload = package.payload;
    if (payload.formatVersion != backupFormatVersion) {
      throw BackupImportException(
        BackupImportErrorKind.unsupportedVersion,
        foundVersion: payload.formatVersion,
        detail: '不支持的备份版本：${payload.formatVersion}',
      );
    }

    final listingIds = <int>{};
    for (final listing in payload.listings) {
      if (!listingIds.add(listing.id)) {
        throw _invalidData('房源 id 重复：${listing.id}');
      }
    }
    final groupIds = <int>{};
    final groupNames = <String>{};
    for (final group in payload.groups) {
      if (!groupIds.add(group.id)) {
        throw _invalidData('分组 id 重复：${group.id}');
      }
      if (!groupNames.add(group.name)) {
        throw _invalidData('分组名称重复：${group.name}');
      }
    }

    _requireUniqueChildIds('固定费用', payload.extraFees.map((e) => e.id));
    _requireListingRefs(
      '固定费用',
      payload.extraFees.map((e) => e.listingId),
      listingIds,
    );
    _requireUniqueChildIds('房源来源', payload.sources.map((e) => e.id));
    _requireListingRefs(
      '房源来源',
      payload.sources.map((e) => e.listingId),
      listingIds,
    );
    _requireUniqueChildIds('家电', payload.appliances.map((e) => e.id));
    _requireListingRefs(
      '家电',
      payload.appliances.map((e) => e.listingId),
      listingIds,
    );
    _requireUniqueChildIds('优点', payload.pros.map((e) => e.id));
    _requireListingRefs('优点', payload.pros.map((e) => e.listingId), listingIds);
    _requireUniqueChildIds('缺点', payload.cons.map((e) => e.id));
    _requireListingRefs('缺点', payload.cons.map((e) => e.listingId), listingIds);

    _requireUniqueChildIds('媒体', payload.media.map((e) => e.id));
    for (final item in payload.media) {
      if (!listingIds.contains(item.listingId)) {
        throw _invalidData('媒体引用了不存在的房源：${item.listingId}');
      }
      _checkMediaEntry(item.relativePath, package.mediaFiles);
      final thumbnail = item.thumbnailRelativePath;
      if (thumbnail != null) {
        _checkMediaEntry(thumbnail, package.mediaFiles);
      }
    }

    _requireUniqueChildIds('房源分组关联', payload.listingGroups.map((e) => e.id));
    final pairs = <(int, int)>{};
    for (final link in payload.listingGroups) {
      if (!listingIds.contains(link.listingId)) {
        throw _invalidData('分组关联引用了不存在的房源：${link.listingId}');
      }
      if (!groupIds.contains(link.groupId)) {
        throw _invalidData('分组关联引用了不存在的分组：${link.groupId}');
      }
      if (!pairs.add((link.listingId, link.groupId))) {
        throw _invalidData('房源分组关联重复：${link.listingId}/${link.groupId}');
      }
    }
  }

  void _checkMediaEntry(String path, Map<String, Uint8List> mediaFiles) {
    if (!_isSafeBackupMediaPath(path)) {
      throw _invalidData('媒体路径不合法：$path');
    }
    if (!mediaFiles.containsKey(path)) {
      throw BackupImportException(
        BackupImportErrorKind.missingMedia,
        detail: path,
      );
    }
  }

  void _requireUniqueChildIds(String label, Iterable<int> ids) {
    final seen = <int>{};
    for (final id in ids) {
      if (!seen.add(id)) {
        throw _invalidData('$label id 重复：$id');
      }
    }
  }

  void _requireListingRefs(
    String label,
    Iterable<int> refs,
    Set<int> listingIds,
  ) {
    for (final id in refs) {
      if (!listingIds.contains(id)) {
        throw _invalidData('$label引用了不存在的房源：$id');
      }
    }
  }

  BackupImportException _invalidData(String detail) =>
      BackupImportException(BackupImportErrorKind.invalidData, detail: detail);

  Future<void> _importReplaceAll(BackupPackage package) async {
    final payload = package.payload;
    await _db.transaction(() async {
      await _clearAllTables();
      for (final listing in payload.listings) {
        await _db.into(_db.listings).insert(listing.toCompanion());
      }
      for (final item in payload.extraFees) {
        await _db.into(_db.listingExtraFees).insert(item.toCompanion());
      }
      for (final item in payload.sources) {
        await _db.into(_db.listingSources).insert(item.toCompanion());
      }
      for (final item in payload.appliances) {
        await _db.into(_db.listingAppliances).insert(item.toCompanion());
      }
      for (final item in payload.pros) {
        await _db.into(_db.listingPros).insert(item.toCompanion());
      }
      for (final item in payload.cons) {
        await _db.into(_db.listingCons).insert(item.toCompanion());
      }
      for (final item in payload.media) {
        await _db.into(_db.mediaItems).insert(item.toCompanion());
      }
      for (final group in payload.groups) {
        await _db.into(_db.groups).insert(group.toCompanion());
      }
      for (final link in payload.listingGroups) {
        await _db.into(_db.listingGroups).insert(link.toCompanion());
      }
    });
    await _writeMediaFiles(package, clearFirst: true);
  }

  Future<void> _importMerge(BackupPackage package) async {
    final payload = package.payload;
    final oldMediaPaths = <String>{};

    await _db.transaction(() async {
      final existingListingIds = {
        for (final row in await _db.select(_db.listings).get()) row.id,
      };
      final importedListingIds = {for (final item in payload.listings) item.id};
      final overwrittenListingIds = existingListingIds.intersection(
        importedListingIds,
      );

      final existingMediaRows = await _db.select(_db.mediaItems).get();
      final importedMediaIds = {for (final item in payload.media) item.id};
      final overwrittenMediaIds = {
        for (final row in existingMediaRows)
          if (importedMediaIds.contains(row.id)) row.id,
      };
      for (final row in existingMediaRows) {
        if (overwrittenListingIds.contains(row.listingId) ||
            overwrittenMediaIds.contains(row.id)) {
          oldMediaPaths.add(row.relativePath);
          final thumbnail = row.thumbnailRelativePath;
          if (thumbnail != null) {
            oldMediaPaths.add(thumbnail);
          }
        }
      }

      // 1. 分组按名称合并：重名复用现有分组 id；新分组保留导入 id，id 冲突就分配新 id。
      final existingGroups = await _db.select(_db.groups).get();
      final existingGroupByName = {
        for (final group in existingGroups) group.name: group,
      };
      final existingGroupIds = {for (final group in existingGroups) group.id};
      var maxGroupId = 0;
      for (final id in existingGroupIds) {
        if (id > maxGroupId) {
          maxGroupId = id;
        }
      }
      for (final group in payload.groups) {
        if (group.id > maxGroupId) {
          maxGroupId = group.id;
        }
      }
      final usedGroupIds = <int>{...existingGroupIds};
      final groupIdMap = <int, int>{};
      final groupsToInsert = <BackupGroup>[];
      for (final group in payload.groups) {
        final existing = existingGroupByName[group.name];
        if (existing != null) {
          groupIdMap[group.id] = existing.id;
          continue;
        }
        if (usedGroupIds.contains(group.id)) {
          maxGroupId += 1;
          groupIdMap[group.id] = maxGroupId;
          usedGroupIds.add(maxGroupId);
          groupsToInsert.add(group.copyWith(id: maxGroupId));
        } else {
          groupIdMap[group.id] = group.id;
          usedGroupIds.add(group.id);
          groupsToInsert.add(group);
        }
      }
      for (final group in groupsToInsert) {
        await _db.into(_db.groups).insert(group.toCompanion());
      }

      // 2. 先按子→父顺序删掉被覆盖房源的旧记录，再删掉按 id 冲突的旧媒体行。
      if (overwrittenListingIds.isNotEmpty) {
        final ids = overwrittenListingIds.toList();
        await (_db.delete(
          _db.listingExtraFees,
        )..where((table) => table.listingId.isIn(ids))).go();
        await (_db.delete(
          _db.listingSources,
        )..where((table) => table.listingId.isIn(ids))).go();
        await (_db.delete(
          _db.listingAppliances,
        )..where((table) => table.listingId.isIn(ids))).go();
        await (_db.delete(
          _db.listingPros,
        )..where((table) => table.listingId.isIn(ids))).go();
        await (_db.delete(
          _db.listingCons,
        )..where((table) => table.listingId.isIn(ids))).go();
        await (_db.delete(
          _db.listingGroups,
        )..where((table) => table.listingId.isIn(ids))).go();
        await (_db.delete(
          _db.mediaItems,
        )..where((table) => table.listingId.isIn(ids))).go();
        await (_db.delete(
          _db.listings,
        )..where((table) => table.id.isIn(ids))).go();
      }
      if (importedMediaIds.isNotEmpty) {
        final ids = importedMediaIds.toList();
        await (_db.delete(
          _db.mediaItems,
        )..where((table) => table.id.isIn(ids))).go();
      }

      // 3. 写入房源主行与除媒体外的子清单：子表主键和未覆盖的现有行冲突时分配新 id。
      for (final listing in payload.listings) {
        await _db.into(_db.listings).insert(listing.toCompanion());
      }

      Future<Map<int, int>> planChildIds(
        Future<Iterable<int>> Function() readExistingIds,
        Iterable<int> importedIds,
      ) async {
        final existingIds = (await readExistingIds()).toSet();
        final payloadIds = importedIds.toList();
        var nextId = 0;
        for (final id in existingIds) {
          if (id > nextId) {
            nextId = id;
          }
        }
        for (final id in payloadIds) {
          if (id > nextId) {
            nextId = id;
          }
        }
        final mapping = <int, int>{};
        for (final id in payloadIds) {
          if (existingIds.contains(id)) {
            nextId += 1;
            mapping[id] = nextId;
          } else {
            mapping[id] = id;
          }
        }
        return mapping;
      }

      final extraFeeIds = await planChildIds(
        () async => [
          for (final row in await _db.select(_db.listingExtraFees).get())
            row.id,
        ],
        payload.extraFees.map((item) => item.id),
      );
      for (final item in payload.extraFees) {
        await _db
            .into(_db.listingExtraFees)
            .insert(item.copyWith(id: extraFeeIds[item.id]!).toCompanion());
      }

      final sourceIds = await planChildIds(
        () async => [
          for (final row in await _db.select(_db.listingSources).get()) row.id,
        ],
        payload.sources.map((item) => item.id),
      );
      for (final item in payload.sources) {
        await _db
            .into(_db.listingSources)
            .insert(item.copyWith(id: sourceIds[item.id]!).toCompanion());
      }

      final applianceIds = await planChildIds(
        () async => [
          for (final row in await _db.select(_db.listingAppliances).get())
            row.id,
        ],
        payload.appliances.map((item) => item.id),
      );
      for (final item in payload.appliances) {
        await _db
            .into(_db.listingAppliances)
            .insert(item.copyWith(id: applianceIds[item.id]!).toCompanion());
      }

      final proIds = await planChildIds(
        () async => [
          for (final row in await _db.select(_db.listingPros).get()) row.id,
        ],
        payload.pros.map((item) => item.id),
      );
      for (final item in payload.pros) {
        await _db
            .into(_db.listingPros)
            .insert(item.copyWith(id: proIds[item.id]!).toCompanion());
      }

      final conIds = await planChildIds(
        () async => [
          for (final row in await _db.select(_db.listingCons).get()) row.id,
        ],
        payload.cons.map((item) => item.id),
      );
      for (final item in payload.cons) {
        await _db
            .into(_db.listingCons)
            .insert(item.copyWith(id: conIds[item.id]!).toCompanion());
      }

      // 媒体按 id 识别并覆盖：冲突的旧行已经删掉，直接按导入的 id 写回。
      for (final item in payload.media) {
        await _db.into(_db.mediaItems).insert(item.toCompanion());
      }

      // 4. 关联关系改指到合并后的分组 id，去重并处理关联行主键冲突。
      final linkIds = await planChildIds(
        () async => [
          for (final row in await _db.select(_db.listingGroups).get()) row.id,
        ],
        payload.listingGroups.map((item) => item.id),
      );
      final insertedPairs = <(int, int)>{};
      for (final link in payload.listingGroups) {
        final groupId = groupIdMap[link.groupId]!;
        if (!insertedPairs.add((link.listingId, groupId))) {
          continue;
        }
        await _db
            .into(_db.listingGroups)
            .insert(
              ListingGroupsCompanion(
                id: Value(linkIds[link.id]!),
                listingId: Value(link.listingId),
                groupId: Value(groupId),
              ),
            );
      }
    });

    await _writeMediaFiles(package, clearFirst: false);

    // 被覆盖房源/媒体行不再引用的旧文件在写入新文件后尽力清理，不影响导入结果。
    if (oldMediaPaths.isNotEmpty) {
      try {
        final remaining = await _db.select(_db.mediaItems).get();
        final referenced = <String>{
          for (final row in remaining) ...[
            row.relativePath,
            if (row.thumbnailRelativePath != null) row.thumbnailRelativePath!,
          ],
        };
        final importedPaths = package.referencedMediaPaths;
        final stale = oldMediaPaths
            .where(
              (path) =>
                  !referenced.contains(path) && !importedPaths.contains(path),
            )
            .toList();
        if (stale.isNotEmpty) {
          await _mediaFileStore.deleteFiles(stale);
        }
      } catch (_) {
        // 旧文件清理失败只留下孤儿文件，不影响已经写入的数据。
      }
    }
  }

  Future<void> _clearAllTables() async {
    await _db.delete(_db.listingGroups).go();
    await _db.delete(_db.mediaItems).go();
    await _db.delete(_db.listingCons).go();
    await _db.delete(_db.listingPros).go();
    await _db.delete(_db.listingAppliances).go();
    await _db.delete(_db.listingSources).go();
    await _db.delete(_db.listingExtraFees).go();
    await _db.delete(_db.listings).go();
    await _db.delete(_db.groups).go();
  }

  Future<void> _writeMediaFiles(
    BackupPackage package, {
    required bool clearFirst,
  }) async {
    if (clearFirst) {
      await _mediaFileStore.clearMedia();
    }
    final paths = package.referencedMediaPaths.toList()..sort();
    for (final path in paths) {
      await _mediaFileStore.writeAt(path, package.mediaFiles[path]!);
    }
  }

  bool _isSafeBackupMediaPath(String path) {
    if (path == backupManifestEntryName || !path.startsWith('media/')) {
      return false;
    }
    if (path.contains('\\')) {
      return false;
    }
    if (!isSafeMediaRelativePath(path)) {
      return false;
    }
    return path
        .split('/')
        .every(
          (segment) => segment.isNotEmpty && segment != '.' && segment != '..',
        );
  }

  bool _isSafeZipDirectoryName(String raw) {
    final normalized = raw.endsWith('/')
        ? raw.substring(0, raw.length - 1)
        : raw;
    if (normalized == 'media') {
      return true;
    }
    return _isSafeBackupMediaPath('$normalized/entry');
  }
}
