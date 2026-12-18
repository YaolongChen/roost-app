import 'package:drift/drift.dart';
import 'package:path/path.dart' as p;
import 'package:roost/data/database/app_database.dart';
import 'package:roost/data/database/tables.dart';
import 'package:roost/domain/listing_draft.dart';
import 'package:roost/domain/listing_enums.dart';
import 'package:roost/domain/listing_fields.dart';
import 'package:roost/domain/listing_group_filter.dart';
import 'package:roost/domain/listing_query.dart';
import 'package:roost/domain/recent_field_values.dart';

export 'package:roost/domain/listing_draft.dart';

/// 一条房源连同它的全部子清单。
class ListingDetail {
  const ListingDetail({
    required this.listing,
    required this.extraFees,
    required this.sources,
    required this.appliances,
    required this.pros,
    required this.cons,
    required this.media,
    required this.groups,
  });

  final Listing listing;
  final List<ListingExtraFee> extraFees;
  final List<ListingSource> sources;
  final List<ListingAppliance> appliances;
  final List<ListingPro> pros;
  final List<ListingCon> cons;
  final List<MediaItem> media;
  final List<Group> groups;
}

/// 新建或重命名分组时，名称与已有分组重复。
class DuplicateGroupNameException implements Exception {
  const DuplicateGroupNameException(this.name);

  final String name;

  @override
  String toString() => '分组名称已存在：$name';
}

/// 房源和分组的读写入口。
class ListingRepository {
  ListingRepository(this._db);

  final AppDatabase _db;

  /// 保存一份草稿：新建或整条覆盖已有房源，连同全部子清单，在一个事务里写入。
  ///
  /// 覆盖已有房源时，子清单先清空再按草稿重写；媒体带 id 的条目保留原来的 id。
  Future<int> saveListing(ListingDraft draft) async {
    final name = draft.name.trim();
    if (name.isEmpty) {
      throw ArgumentError.value(draft.name, 'name', '房源名称不能为空');
    }
    _checkLocation(draft);
    _checkRanges(draft);
    _checkAppliances(draft);
    _checkMedia(draft.media);

    return _db.transaction(() async {
      final now = DateTime.now();
      final row = ListingsCompanion(
        name: Value(name),
        updatedAt: Value(now),
        address: Value(draft.address),
        longitude: Value(draft.longitude),
        latitude: Value(draft.latitude),
        nearestDoorDistanceMeters: Value(draft.nearestDoorDistanceMeters),
        fullAddressText: Value(draft.fullAddressText),
        rentalType: Value(draft.rentalType),
        landlordType: Value(draft.landlordType),
        viewingStatus: Value(draft.viewingStatus),
        viewingDate: Value(draft.viewingDate),
        landlordName: Value(draft.landlordName),
        landlordPhone: Value(draft.landlordPhone),
        landlordWechat: Value(draft.landlordWechat),
        landlordContactNote: Value(draft.landlordContactNote),
        buildingArea: Value(draft.buildingArea),
        layoutRooms: Value(draft.layoutRooms),
        layoutHalls: Value(draft.layoutHalls),
        layoutBathrooms: Value(draft.layoutBathrooms),
        floor: Value(draft.floor),
        totalFloors: Value(draft.totalFloors),
        hasElevator: Value(draft.hasElevator),
        orientation: Value(draft.orientation),
        decorationLevel: Value(draft.decorationLevel),
        balcony: Value(draft.balcony),
        kitchenType: Value(draft.kitchenType),
        bathroomCount: Value(draft.bathroomCount),
        bathroomType: Value(draft.bathroomType),
        bathroomWetDrySeparated: Value(draft.bathroomWetDrySeparated),
        monthlyRent: Value(draft.monthlyRent),
        depositMonths: Value(draft.depositMonths),
        paymentCycleMonths: Value(draft.paymentCycleMonths),
        waterBillingMethod: Value(draft.waterBillingMethod),
        waterUnitPrice: Value(draft.waterUnitPrice),
        waterMonthlyEstimate: Value(draft.waterMonthlyEstimate),
        electricityBillingMethod: Value(draft.electricityBillingMethod),
        electricityUnitPrice: Value(draft.electricityUnitPrice),
        electricityMonthlyEstimate: Value(draft.electricityMonthlyEstimate),
        agencyFeeType: Value(draft.agencyFeeType),
        agencyFeeValue: Value(draft.agencyFeeValue),
        minLeaseMonths: Value(draft.minLeaseMonths),
        availableFrom: Value(draft.availableFrom),
        daylightDayLevel: Value(draft.daylightDayLevel),
        daylightDayLux: Value(draft.daylightDayLux),
        daylightDayNote: Value(draft.daylightDayNote),
        daylightNightLevel: Value(draft.daylightNightLevel),
        daylightNightLux: Value(draft.daylightNightLux),
        daylightNightNote: Value(draft.daylightNightNote),
        noiseDayLevel: Value(draft.noiseDayLevel),
        noiseDayDb: Value(draft.noiseDayDb),
        noiseDayNote: Value(draft.noiseDayNote),
        noiseNightLevel: Value(draft.noiseNightLevel),
        noiseNightDb: Value(draft.noiseNightDb),
        noiseNightNote: Value(draft.noiseNightNote),
        hygieneLevel: Value(draft.hygieneLevel),
        hygieneNote: Value(draft.hygieneNote),
        waterPressureLevel: Value(draft.waterPressureLevel),
        waterPressureNote: Value(draft.waterPressureNote),
        drainageLevel: Value(draft.drainageLevel),
        drainageNote: Value(draft.drainageNote),
        landlordImpression: Value(draft.landlordImpression),
        overallRating: Value(draft.overallRating),
      );

      final int listingId;
      if (draft.id == null) {
        listingId = await _db
            .into(_db.listings)
            .insert(row.copyWith(createdAt: Value(now)));
      } else {
        listingId = draft.id!;
        final changed = await (_db.update(
          _db.listings,
        )..where((table) => table.id.equals(listingId))).write(row);
        if (changed == 0) {
          throw StateError('要保存的房源不存在：$listingId');
        }
      }

      await _clearChildren(listingId);
      await _insertChildren(listingId, draft, now);
      return listingId;
    });
  }

  /// 读出一条房源连同它的全部子清单；不存在时返回 null。
  Future<ListingDetail?> getListing(int id) async {
    final listing = await (_db.select(
      _db.listings,
    )..where((table) => table.id.equals(id))).getSingleOrNull();
    if (listing == null) {
      return null;
    }

    return ListingDetail(
      listing: listing,
      extraFees:
          await (_db.select(_db.listingExtraFees)
                ..where((table) => table.listingId.equals(id))
                ..orderBy([(table) => OrderingTerm.asc(table.position)]))
              .get(),
      sources:
          await (_db.select(_db.listingSources)
                ..where((table) => table.listingId.equals(id))
                ..orderBy([(table) => OrderingTerm.asc(table.position)]))
              .get(),
      appliances:
          await (_db.select(_db.listingAppliances)
                ..where((table) => table.listingId.equals(id))
                ..orderBy([(table) => OrderingTerm.asc(table.position)]))
              .get(),
      pros:
          await (_db.select(_db.listingPros)
                ..where((table) => table.listingId.equals(id))
                ..orderBy([(table) => OrderingTerm.asc(table.position)]))
              .get(),
      cons:
          await (_db.select(_db.listingCons)
                ..where((table) => table.listingId.equals(id))
                ..orderBy([(table) => OrderingTerm.asc(table.position)]))
              .get(),
      media: await _mediaOf(id),
      groups: await _groupsOf(id),
    );
  }

  /// 按查询条件筛选并排序后的房源；没有条件时是全部房源，最近更新的排在前面。
  Stream<List<Listing>> watchListings(ListingQuery query) {
    final select = _db.select(_db.listings);
    final search = query.search.trim();
    if (search.isNotEmpty) {
      final pattern = '%${_escapeLike(search)}%';
      select.where(
        (table) =>
            table.name.like(pattern, escapeChar: r'\') |
            table.address.like(pattern, escapeChar: r'\'),
      );
    }
    final statuses = query.viewingStatuses;
    if (statuses.isNotEmpty) {
      select.where((table) => table.viewingStatus.isInValues(statuses));
    }
    final minRent = query.minRent;
    if (minRent != null) {
      select.where((table) => table.monthlyRent.isBiggerOrEqualValue(minRent));
    }
    final maxRent = query.maxRent;
    if (maxRent != null) {
      select.where((table) => table.monthlyRent.isSmallerOrEqualValue(maxRent));
    }
    final groups = query.groups;
    if (groups.isActive) {
      select.where((_) => _matchesGroups(groups));
    }
    return (select..orderBy([
          (table) => _sortTerm(table, query),
          if (query.sort != ListingSort.recentlyUpdated)
            (table) => OrderingTerm.desc(table.updatedAt),
          (table) => OrderingTerm.desc(table.id),
        ]))
        .watch();
  }

  /// 录入表单的「最近用过的值」：取自最近更新的房源里已经填过的值。
  ///
  /// 房源按 updatedAt、id 从新到旧；来源平台按同一房源里来源的 position 顺序。
  /// 不另存预设，每次需要时从房源表与来源表现取。
  Future<RecentFieldValues> getRecentFieldValues() async {
    final listings =
        await (_db.select(_db.listings)..orderBy([
              (table) => OrderingTerm.desc(table.updatedAt),
              (table) => OrderingTerm.desc(table.id),
            ]))
            .get();
    if (listings.isEmpty) {
      return RecentFieldValues.empty;
    }
    final sources = await (_db.select(
      _db.listingSources,
    )..orderBy([(table) => OrderingTerm.asc(table.position)])).get();
    final platformsByListing = <int, List<String?>>{};
    for (final source in sources) {
      platformsByListing
          .putIfAbsent(source.listingId, () => <String?>[])
          .add(source.platform);
    }
    return extractRecentFieldValues([
      for (final listing in listings)
        RecentListingValues(
          depositMonths: listing.depositMonths,
          paymentCycleMonths: listing.paymentCycleMonths,
          waterBillingMethod: listing.waterBillingMethod,
          waterUnitPrice: listing.waterUnitPrice,
          electricityBillingMethod: listing.electricityBillingMethod,
          electricityUnitPrice: listing.electricityUnitPrice,
          agencyFeeType: listing.agencyFeeType,
          agencyFeeValue: listing.agencyFeeValue,
          sourcePlatforms: platformsByListing[listing.id] ?? const [],
        ),
    ]);
  }

  /// 分组筛选的命中条件：属于任一选中分组，或者（选了「未分组」时）不属于任何分组。
  Expression<bool> _matchesGroups(ListingGroupFilter groups) {
    final links = _db.listingGroups;
    final inNoGroup = notExistsQuery(
      _db.selectOnly(links)
        ..addColumns([links.id])
        ..where(links.listingId.equalsExp(_db.listings.id)),
    );
    if (groups.groupIds.isEmpty) {
      return inNoGroup;
    }
    final inSelectedGroup = existsQuery(
      _db.selectOnly(links)
        ..addColumns([links.id])
        ..where(
          links.listingId.equalsExp(_db.listings.id) &
              links.groupId.isIn(groups.groupIds),
        ),
    );
    return groups.includeUngrouped
        ? inSelectedGroup | inNoGroup
        : inSelectedGroup;
  }

  /// 当前排序字段的排序项；可空的字段空值排在最后。
  OrderingTerm _sortTerm(Listings table, ListingQuery query) {
    final mode = query.descending ? OrderingMode.desc : OrderingMode.asc;
    return switch (query.sort) {
      ListingSort.recentlyUpdated => OrderingTerm(
        expression: table.updatedAt,
        mode: mode,
      ),
      ListingSort.monthlyRent => OrderingTerm(
        expression: table.monthlyRent,
        mode: mode,
        nulls: NullsOrder.last,
      ),
      ListingSort.overallRating => OrderingTerm(
        expression: table.overallRating,
        mode: mode,
        nulls: NullsOrder.last,
      ),
      ListingSort.buildingArea => OrderingTerm(
        expression: table.buildingArea,
        mode: mode,
        nulls: NullsOrder.last,
      ),
      ListingSort.viewingDate => OrderingTerm(
        expression: table.viewingDate,
        mode: mode,
        nulls: NullsOrder.last,
      ),
    };
  }

  /// 删除一条房源，连同它的子记录和分组关联。
  ///
  /// 返回被删掉的媒体文件相对路径（缩略图也在内），调用方据此清理沙盒里的文件。
  Future<List<String>> deleteListing(int id) {
    return _db.transaction(() async {
      final media = await _mediaOf(id);
      final paths = [
        for (final item in media) item.relativePath,
        for (final item in media)
          if (item.thumbnailRelativePath != null) item.thumbnailRelativePath!,
      ];

      await _clearChildren(id);
      await (_db.delete(
        _db.listings,
      )..where((table) => table.id.equals(id))).go();
      return paths;
    });
  }

  /// 删除一条媒体记录，返回它的文件相对路径（缩略图也在内），调用方据此清理文件。
  ///
  /// 只删属于 [listingId] 的那一条；找不到时什么都不做，返回空列表。
  Future<List<String>> deleteMediaItem(int listingId, int mediaId) {
    return _db.transaction(() async {
      final item =
          await (_db.select(_db.mediaItems)..where(
                (table) =>
                    table.id.equals(mediaId) &
                    table.listingId.equals(listingId),
              ))
              .getSingleOrNull();
      if (item == null) {
        return const [];
      }
      await (_db.delete(
        _db.mediaItems,
      )..where((table) => table.id.equals(mediaId))).go();
      await (_db.update(_db.listings)
            ..where((table) => table.id.equals(listingId)))
          .write(ListingsCompanion(updatedAt: Value(DateTime.now())));
      return [
        item.relativePath,
        if (item.thumbnailRelativePath != null) item.thumbnailRelativePath!,
      ];
    });
  }

  /// 新建一个分组；名称唯一，重名时抛 [DuplicateGroupNameException]。
  Future<int> createGroup(String name) async {
    final trimmed = _checkedGroupName(name);
    return _db.transaction(
      () => _writeUniqueGroupName(
        trimmed,
        write: () => _db
            .into(_db.groups)
            .insert(
              GroupsCompanion(
                name: Value(trimmed),
                createdAt: Value(DateTime.now()),
              ),
            ),
      ),
    );
  }

  /// 重命名一个分组；改成别的已存在的名称时抛 [DuplicateGroupNameException]。
  Future<void> renameGroup(int id, String name) async {
    final trimmed = _checkedGroupName(name);
    await _db.transaction(() async {
      final group = await (_db.select(
        _db.groups,
      )..where((table) => table.id.equals(id))).getSingleOrNull();
      if (group == null) {
        throw StateError('要重命名的分组不存在：$id');
      }
      if (group.name == trimmed) {
        return;
      }
      await _writeUniqueGroupName(
        trimmed,
        exceptId: id,
        write: () =>
            (_db.update(_db.groups)..where((table) => table.id.equals(id)))
                .write(GroupsCompanion(name: Value(trimmed))),
      );
    });
  }

  /// 删除一个分组：只解除房源与它的归属关系，不删除房源。
  Future<void> deleteGroup(int id) {
    return _db.transaction(() async {
      await (_db.delete(
        _db.listingGroups,
      )..where((table) => table.groupId.equals(id))).go();
      await (_db.delete(
        _db.groups,
      )..where((table) => table.id.equals(id))).go();
    });
  }

  /// 新建一个分组名称的校验与去空白；分组名来自用户输入。
  String _checkedGroupName(String name) {
    final trimmed = name.trim();
    if (trimmed.isEmpty) {
      throw ArgumentError.value(name, 'name', '分组名称不能为空');
    }
    return trimmed;
  }

  Future<bool> _groupNameExists(String name, {int? exceptId}) async {
    final query = _db.select(_db.groups)
      ..where((table) => table.name.equals(name));
    if (exceptId != null) {
      query.where((table) => table.id.equals(exceptId).not());
    }
    return (await query.get()).isNotEmpty;
  }

  /// 名称没被别的分组占用时执行写入；数据库唯一约束是最后一道防线。
  Future<T> _writeUniqueGroupName<T>(
    String name, {
    int? exceptId,
    required Future<T> Function() write,
  }) async {
    if (await _groupNameExists(name, exceptId: exceptId)) {
      throw DuplicateGroupNameException(name);
    }
    try {
      return await write();
    } catch (_) {
      if (await _groupNameExists(name, exceptId: exceptId)) {
        throw DuplicateGroupNameException(name);
      }
      rethrow;
    }
  }

  /// 全部分组，按名称排序。
  Future<List<Group>> getGroups() {
    return (_db.select(
      _db.groups,
    )..orderBy([(table) => OrderingTerm.asc(table.name)])).get();
  }

  /// 全部分组，按名称排序。
  Stream<List<Group>> watchGroups() {
    return (_db.select(
      _db.groups,
    )..orderBy([(table) => OrderingTerm.asc(table.name)])).watch();
  }

  /// 全部房源与分组的关联，用于列表卡片显示所属分组。
  Stream<List<ListingGroup>> watchListingGroups() {
    return _db.select(_db.listingGroups).watch();
  }

  /// 全部房源的封面照片，用于列表卡片。
  Stream<List<MediaItem>> watchCoverMedia() {
    return (_db.select(
      _db.mediaItems,
    )..where((table) => table.isCover.equals(true))).watch();
  }

  Future<List<MediaItem>> _mediaOf(int listingId) {
    return (_db.select(_db.mediaItems)
          ..where((table) => table.listingId.equals(listingId))
          ..orderBy([(table) => OrderingTerm.asc(table.position)]))
        .get();
  }

  Future<List<Group>> _groupsOf(int listingId) async {
    final rows =
        await (_db.select(_db.listingGroups).join([
                innerJoin(
                  _db.groups,
                  _db.groups.id.equalsExp(_db.listingGroups.groupId),
                ),
              ])
              ..where(_db.listingGroups.listingId.equals(listingId))
              ..orderBy([OrderingTerm.asc(_db.groups.name)]))
            .get();
    return [for (final row in rows) row.readTable(_db.groups)];
  }

  Future<void> _clearChildren(int listingId) async {
    await (_db.delete(
      _db.listingExtraFees,
    )..where((table) => table.listingId.equals(listingId))).go();
    await (_db.delete(
      _db.listingSources,
    )..where((table) => table.listingId.equals(listingId))).go();
    await (_db.delete(
      _db.listingAppliances,
    )..where((table) => table.listingId.equals(listingId))).go();
    await (_db.delete(
      _db.listingPros,
    )..where((table) => table.listingId.equals(listingId))).go();
    await (_db.delete(
      _db.listingCons,
    )..where((table) => table.listingId.equals(listingId))).go();
    await (_db.delete(
      _db.mediaItems,
    )..where((table) => table.listingId.equals(listingId))).go();
    await (_db.delete(
      _db.listingGroups,
    )..where((table) => table.listingId.equals(listingId))).go();
  }

  Future<void> _insertChildren(
    int listingId,
    ListingDraft draft,
    DateTime now,
  ) async {
    for (var i = 0; i < draft.extraFees.length; i++) {
      final fee = draft.extraFees[i];
      await _db
          .into(_db.listingExtraFees)
          .insert(
            ListingExtraFeesCompanion.insert(
              listingId: listingId,
              position: i,
              name: fee.name,
              amount: Value(fee.amount),
              period: Value(fee.period),
            ),
          );
    }

    for (var i = 0; i < draft.sources.length; i++) {
      final source = draft.sources[i];
      await _db
          .into(_db.listingSources)
          .insert(
            ListingSourcesCompanion.insert(
              listingId: listingId,
              position: i,
              platform: Value(source.platform),
              linkOrNote: Value(source.linkOrNote),
            ),
          );
    }

    for (var i = 0; i < draft.appliances.length; i++) {
      final appliance = draft.appliances[i];
      await _db
          .into(_db.listingAppliances)
          .insert(
            ListingAppliancesCompanion.insert(
              listingId: listingId,
              position: i,
              name: appliance.name,
              quantity: Value(appliance.quantity),
            ),
          );
    }

    for (var i = 0; i < draft.pros.length; i++) {
      await _db
          .into(_db.listingPros)
          .insert(
            ListingProsCompanion.insert(
              listingId: listingId,
              position: i,
              content: draft.pros[i],
            ),
          );
    }

    for (var i = 0; i < draft.cons.length; i++) {
      await _db
          .into(_db.listingCons)
          .insert(
            ListingConsCompanion.insert(
              listingId: listingId,
              position: i,
              content: draft.cons[i],
            ),
          );
    }

    for (var i = 0; i < draft.media.length; i++) {
      final item = draft.media[i];
      await _db
          .into(_db.mediaItems)
          .insert(
            MediaItemsCompanion.insert(
              id: item.id == null ? const Value.absent() : Value(item.id!),
              listingId: listingId,
              position: i,
              kind: item.kind,
              relativePath: item.relativePath,
              thumbnailRelativePath: Value(item.thumbnailRelativePath),
              isCover: Value(item.isCover),
              spaceTags: Value(item.spaceTags),
              createdAt: now,
            ),
          );
    }

    for (final groupId in draft.groupIds.toSet()) {
      await _db
          .into(_db.listingGroups)
          .insert(
            ListingGroupsCompanion.insert(
              listingId: listingId,
              groupId: groupId,
            ),
          );
    }
  }

  /// 地址只来自定位：没有经纬度就没有地址；经纬度必须成对出现。
  void _checkLocation(ListingDraft draft) {
    final hasAddress =
        draft.address != null && draft.address!.trim().isNotEmpty;
    final hasLongitude = draft.longitude != null;
    final hasLatitude = draft.latitude != null;

    if (hasLongitude != hasLatitude) {
      throw ArgumentError('经度和纬度必须同时有或同时没有');
    }
    if (hasAddress && !hasLongitude) {
      throw ArgumentError('地址只来自定位：没有经纬度时地址必须为空');
    }
  }

  /// 按字段登记表校验有取值范围的整数：等级是 1 到 5，综合评分是 1 到 10。
  void _checkRanges(ListingDraft draft) {
    for (final field in listingFields) {
      final min = field.minValue;
      final max = field.maxValue;
      if (min == null || max == null) {
        continue;
      }
      final value = field.read(draft);
      if (value is int && (value < min || value > max)) {
        throw ArgumentError('${field.key} 必须在 $min 到 $max 之间');
      }
    }
  }

  /// 家电数量必须是正整数。
  void _checkAppliances(ListingDraft draft) {
    for (final appliance in draft.appliances) {
      if (appliance.quantity < 1) {
        throw ArgumentError('家电数量必须是正整数');
      }
    }
  }

  /// 封面只能是照片，一条房源最多一张封面；媒体文件只存相对路径。
  void _checkMedia(List<MediaDraft> media) {
    final covers = media.where((item) => item.isCover).toList();
    if (covers.length > 1) {
      throw ArgumentError('一条房源最多一张封面');
    }
    for (final cover in covers) {
      if (cover.kind != MediaKind.photo) {
        throw ArgumentError('只有照片能当封面');
      }
    }

    for (final item in media) {
      _checkRelativePath(item.relativePath);
      final thumbnail = item.thumbnailRelativePath;
      if (thumbnail != null) {
        _checkRelativePath(thumbnail);
      }
    }
  }

  /// LIKE 模式里的通配符按字面匹配：转义 \\、% 和 _。
  String _escapeLike(String value) => value
      .replaceAll(r'\', r'\\')
      .replaceAll('%', r'\%')
      .replaceAll('_', r'\_');

  void _checkRelativePath(String path) {
    final isAbsolute =
        p.isAbsolute(path) ||
        p.posix.isAbsolute(path) ||
        p.windows.isAbsolute(path);
    if (path.trim().isEmpty || isAbsolute) {
      throw ArgumentError('媒体文件只存相对路径：$path');
    }
  }
}

/// 把从数据库读出的媒体转成草稿里的媒体条目。
extension MediaItemToDraft on MediaItem {
  MediaDraft toDraft() {
    return MediaDraft(
      id: id,
      kind: kind,
      relativePath: relativePath,
      thumbnailRelativePath: thumbnailRelativePath,
      isCover: isCover,
      spaceTags: spaceTags,
    );
  }
}

/// 把从数据库读出的房源转回表单用的草稿，保留所有子清单。
extension ListingDetailToDraft on ListingDetail {
  ListingDraft toDraft() {
    return ListingDraft(
      id: listing.id,
      name: listing.name,
      address: listing.address,
      longitude: listing.longitude,
      latitude: listing.latitude,
      nearestDoorDistanceMeters: listing.nearestDoorDistanceMeters,
      fullAddressText: listing.fullAddressText,
      rentalType: listing.rentalType,
      landlordType: listing.landlordType,
      viewingStatus: listing.viewingStatus,
      viewingDate: listing.viewingDate,
      landlordName: listing.landlordName,
      landlordPhone: listing.landlordPhone,
      landlordWechat: listing.landlordWechat,
      landlordContactNote: listing.landlordContactNote,
      buildingArea: listing.buildingArea,
      layoutRooms: listing.layoutRooms,
      layoutHalls: listing.layoutHalls,
      layoutBathrooms: listing.layoutBathrooms,
      floor: listing.floor,
      totalFloors: listing.totalFloors,
      hasElevator: listing.hasElevator,
      orientation: listing.orientation,
      decorationLevel: listing.decorationLevel,
      balcony: listing.balcony,
      kitchenType: listing.kitchenType,
      bathroomCount: listing.bathroomCount,
      bathroomType: listing.bathroomType,
      bathroomWetDrySeparated: listing.bathroomWetDrySeparated,
      monthlyRent: listing.monthlyRent,
      depositMonths: listing.depositMonths,
      paymentCycleMonths: listing.paymentCycleMonths,
      waterBillingMethod: listing.waterBillingMethod,
      waterUnitPrice: listing.waterUnitPrice,
      waterMonthlyEstimate: listing.waterMonthlyEstimate,
      electricityBillingMethod: listing.electricityBillingMethod,
      electricityUnitPrice: listing.electricityUnitPrice,
      electricityMonthlyEstimate: listing.electricityMonthlyEstimate,
      agencyFeeType: listing.agencyFeeType,
      agencyFeeValue: listing.agencyFeeValue,
      minLeaseMonths: listing.minLeaseMonths,
      availableFrom: listing.availableFrom,
      daylightDayLevel: listing.daylightDayLevel,
      daylightDayLux: listing.daylightDayLux,
      daylightDayNote: listing.daylightDayNote,
      daylightNightLevel: listing.daylightNightLevel,
      daylightNightLux: listing.daylightNightLux,
      daylightNightNote: listing.daylightNightNote,
      noiseDayLevel: listing.noiseDayLevel,
      noiseDayDb: listing.noiseDayDb,
      noiseDayNote: listing.noiseDayNote,
      noiseNightLevel: listing.noiseNightLevel,
      noiseNightDb: listing.noiseNightDb,
      noiseNightNote: listing.noiseNightNote,
      hygieneLevel: listing.hygieneLevel,
      hygieneNote: listing.hygieneNote,
      waterPressureLevel: listing.waterPressureLevel,
      waterPressureNote: listing.waterPressureNote,
      drainageLevel: listing.drainageLevel,
      drainageNote: listing.drainageNote,
      landlordImpression: listing.landlordImpression,
      overallRating: listing.overallRating,
      extraFees: [
        for (final fee in extraFees)
          ExtraFeeDraft(name: fee.name, amount: fee.amount, period: fee.period),
      ],
      sources: [
        for (final source in sources)
          ListingSourceDraft(
            platform: source.platform,
            linkOrNote: source.linkOrNote,
          ),
      ],
      appliances: [
        for (final appliance in appliances)
          ApplianceDraft(name: appliance.name, quantity: appliance.quantity),
      ],
      pros: [for (final pro in pros) pro.content],
      cons: [for (final con in cons) con.content],
      media: [for (final item in media) item.toDraft()],
      groupIds: [for (final group in groups) group.id],
    );
  }
}
