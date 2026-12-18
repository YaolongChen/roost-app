import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:roost/data/backup/backup_platform.dart';
import 'package:roost/data/database/app_database.dart';
import 'package:roost/data/repositories/listing_repository.dart';
import 'package:roost/domain/listing_enums.dart';

import '../support/fake_backup_platform.dart';
import '../support/media_fixtures.dart';
import '../support/roost_app_harness.dart';

Map<String, dynamic> _listing({
  required int id,
  required String name,
  String viewingStatus = 'toView',
}) => {
  'id': id,
  'name': name,
  'createdAt': '2026-06-01T00:00:00.000',
  'updatedAt': '2026-06-02T00:00:00.000',
  'viewingStatus': viewingStatus,
};

Map<String, dynamic> _media({
  required int id,
  required int listingId,
  required String relativePath,
  String? thumbnailRelativePath,
}) => {
  'id': id,
  'listingId': listingId,
  'position': 0,
  'kind': 'photo',
  'relativePath': relativePath,
  'thumbnailRelativePath': ?thumbnailRelativePath,
  'isCover': false,
  'createdAt': '2026-06-01T00:00:00.000',
};

Map<String, dynamic> _group({required int id, required String name}) => {
  'id': id,
  'name': name,
  'createdAt': '2026-06-01T00:00:00.000',
};

Uint8List _backupZip({
  int formatVersion = 1,
  List<Map<String, dynamic>> listings = const [],
  List<Map<String, dynamic>> extraFees = const [],
  List<Map<String, dynamic>> media = const [],
  List<Map<String, dynamic>> groups = const [],
  List<Map<String, dynamic>> listingGroups = const [],
  Map<String, List<int>> files = const {},
}) {
  final manifest = {
    'formatVersion': formatVersion,
    'exportedAt': '2026-06-01T00:00:00.000',
    'listings': listings,
    'extraFees': extraFees,
    'sources': <Object>[],
    'appliances': <Object>[],
    'pros': <Object>[],
    'cons': <Object>[],
    'media': media,
    'groups': groups,
    'listingGroups': listingGroups,
  };
  final archive = Archive();
  archive.add(ArchiveFile.string('backup.json', jsonEncode(manifest)));
  for (final entry in files.entries) {
    archive.add(ArchiveFile.bytes(entry.key, entry.value));
  }
  return ZipEncoder().encodeBytes(archive);
}

Future<void> _openSettings(WidgetTester tester) async {
  final navigationBar = find.byType(NavigationBar);
  await tester.tap(
    find.descendant(of: navigationBar, matching: find.text('设置')),
  );
  await tester.pumpAndSettle();
}

Future<void> _seedListing(
  WidgetTester tester,
  RoostTestApp app, {
  required String name,
  List<int> groupIds = const [],
  List<MediaDraft> media = const [],
}) async {
  await saveListingForTest(
    tester,
    ListingRepository(app.database),
    ListingDraft(name: name, groupIds: groupIds, media: media),
  );
  await tester.pumpAndSettle();
}

Future<List<({int id, String name})>> _listingRows(
  WidgetTester tester,
  RoostTestApp app,
) async {
  final rows = await tester.runAsync(
    () => app.database.select(app.database.listings).get(),
  );
  return [for (final row in rows!) (id: row.id, name: row.name)];
}

Future<List<T>> _readTable<T>(
  WidgetTester tester,
  RoostTestApp app,
  Future<List<T>> Function(AppDatabase db) read,
) async {
  return (await tester.runAsync(() => read(app.database)))!;
}

void main() {
  testWidgets('设置页导出备份：生成带版本号的 ZIP，写临时文件并交给系统分享', (tester) async {
    final writer = FakeBackupTempFileWriter();
    final sharer = FakeBackupSharer();
    final app = await pumpRoostApp(
      tester,
      backupTempFileWriter: writer,
      backupSharer: sharer,
    );
    File('${app.mediaDirectory.path}/media/1/living.jpg')
      ..createSync(recursive: true)
      ..writeAsBytesSync(photoPngBytes);
    await _seedListing(
      tester,
      app,
      name: '阳光里两居',
      media: [
        MediaDraft(kind: MediaKind.photo, relativePath: 'media/1/living.jpg'),
      ],
    );
    await _openSettings(tester);

    expect(find.text('导出备份'), findsOneWidget);
    await tester.tap(find.text('导出备份'));
    await tester.pump();
    await pumpUntil(tester, () => sharer.sharedPaths.isNotEmpty);

    expect(writer.writeCalls, 1);
    expect(sharer.sharedPaths, [writer.path]);
    final archive = ZipDecoder().decodeBytes(
      writer.writtenBytes!,
      verify: true,
    );
    final manifest = jsonDecode(
      utf8.decode(archive.find('backup.json')!.content),
    ) as Map<String, dynamic>;
    expect(manifest['formatVersion'], 1);
    expect((manifest['listings'] as List).single['name'], '阳光里两居');
    expect(archive.find('media/1/living.jpg')!.content, photoPngBytes);
    expect(find.text('备份已生成并分享'), findsOneWidget);
  });

  testWidgets('整体覆盖导入：清空现有数据，写入导入包的全部内容与媒体文件', (tester) async {
    final zip = _backupZip(
      listings: [_listing(id: 5, name: '导入的房源')],
      extraFees: [
        {
          'id': 3,
          'listingId': 5,
          'position': 0,
          'name': '物业费',
          'amount': 180.5,
          'period': 'monthly',
        },
      ],
      media: [
        _media(id: 7, listingId: 5, relativePath: 'media/imported/new.jpg'),
      ],
      groups: [_group(id: 2, name: '新分组')],
      listingGroups: [
        {'id': 1, 'listingId': 5, 'groupId': 2},
      ],
      files: {
        'media/imported/new.jpg': [7, 7, 7],
      },
    );
    final picker = FakeBackupFilePicker(
      nextFile: PickedBackupFile(name: 'backup.zip', bytes: zip),
    );
    final app = await pumpRoostApp(tester, backupFilePicker: picker);
    File('${app.mediaDirectory.path}/media/old.jpg')
      ..createSync(recursive: true)
      ..writeAsBytesSync([1, 1]);
    await _seedListing(
      tester,
      app,
      name: '旧房源',
      media: [MediaDraft(kind: MediaKind.photo, relativePath: 'media/old.jpg')],
    );
    await _openSettings(tester);

    await tester.tap(find.text('导入备份'));
    await tester.pumpAndSettle();
    expect(find.textContaining('清空现有全部数据'), findsOneWidget);
    await tester.tap(find.text('整体覆盖'));
    await tester.pump();
    await pumpUntil(tester, () => find.text('导入完成').evaluate().isNotEmpty);

    final listings = await _listingRows(tester, app);
    expect(listings, [(id: 5, name: '导入的房源')]);
    final media = await _readTable(
      tester,
      app,
      (db) => db.select(db.mediaItems).get(),
    );
    expect(media.single.id, 7);
    expect(media.single.listingId, 5);
    final groups = await _readTable(
      tester,
      app,
      (db) => db.select(db.groups).get(),
    );
    expect(groups.single.name, '新分组');
    final links = await _readTable(
      tester,
      app,
      (db) => db.select(db.listingGroups).get(),
    );
    expect(
      [for (final link in links) (link.listingId, link.groupId)],
      [(5, 2)],
    );
    expect(
      File('${app.mediaDirectory.path}/media/old.jpg').existsSync(),
      isFalse,
    );
    expect(
      File('${app.mediaDirectory.path}/media/imported/new.jpg')
          .readAsBytesSync(),
      [7, 7, 7],
    );
  });

  testWidgets('合并导入先提示覆盖条数，取消后不改动任何数据', (tester) async {
    final zip = _backupZip(
      listings: [_listing(id: 1, name: '导入覆盖后的房源')],
      media: [_media(id: 1, listingId: 1, relativePath: 'media/new/cover.jpg')],
      groups: [
        _group(id: 3, name: '海淀'),
        _group(id: 1, name: '新分组'),
      ],
      listingGroups: [
        {'id': 1, 'listingId': 1, 'groupId': 3},
        {'id': 2, 'listingId': 1, 'groupId': 1},
      ],
      files: {
        'media/new/cover.jpg': [5, 5, 5],
      },
    );
    final picker = FakeBackupFilePicker(
      nextFile: PickedBackupFile(name: 'backup.zip', bytes: zip),
    );
    final app = await pumpRoostApp(tester, backupFilePicker: picker);
    final oldFile = File('${app.mediaDirectory.path}/media/old.jpg')
      ..createSync(recursive: true)
      ..writeAsBytesSync([2, 2]);
    final groupId = await createGroupForTest(
      tester,
      ListingRepository(app.database),
      '海淀',
    );
    await _seedListing(
      tester,
      app,
      name: '旧名称',
      groupIds: [groupId],
      media: [MediaDraft(kind: MediaKind.photo, relativePath: 'media/old.jpg')],
    );
    await _openSettings(tester);

    await tester.tap(find.text('导入备份'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('合并'));
    await pumpUntil(
      tester,
      () => find.text('将覆盖 1 条房源、1 条媒体，分组按名称合并。确定继续吗？').evaluate().isNotEmpty,
    );
    expect(find.text('合并导入'), findsOneWidget);
    await tester.tap(find.text('取消'));
    await tester.pumpAndSettle();

    expect(find.text('将覆盖 1 条房源、1 条媒体，分组按名称合并。确定继续吗？'), findsNothing);
    expect(await _listingRows(tester, app), [(id: 1, name: '旧名称')]);
    final media = await _readTable(
      tester,
      app,
      (db) => db.select(db.mediaItems).get(),
    );
    expect(media.single.relativePath, 'media/old.jpg');
    expect(oldFile.existsSync(), isTrue);
    expect(
      File('${app.mediaDirectory.path}/media/new/cover.jpg').existsSync(),
      isFalse,
    );
  });

  testWidgets('合并导入确认后按 ID 覆盖房源和媒体，重名分组合并并重指关联', (tester) async {
    final zip = _backupZip(
      listings: [_listing(id: 1, name: '导入覆盖后的房源')],
      media: [_media(id: 1, listingId: 1, relativePath: 'media/new/cover.jpg')],
      groups: [
        _group(id: 3, name: '海淀'),
        _group(id: 1, name: '新分组'),
      ],
      listingGroups: [
        {'id': 1, 'listingId': 1, 'groupId': 3},
        {'id': 2, 'listingId': 1, 'groupId': 1},
      ],
      files: {
        'media/new/cover.jpg': [5, 5, 5],
      },
    );
    final picker = FakeBackupFilePicker(
      nextFile: PickedBackupFile(name: 'backup.zip', bytes: zip),
    );
    final app = await pumpRoostApp(tester, backupFilePicker: picker);
    File('${app.mediaDirectory.path}/media/old.jpg')
      ..createSync(recursive: true)
      ..writeAsBytesSync([2, 2]);
    final groupId = await createGroupForTest(
      tester,
      ListingRepository(app.database),
      '海淀',
    );
    await _seedListing(
      tester,
      app,
      name: '旧名称',
      groupIds: [groupId],
      media: [MediaDraft(kind: MediaKind.photo, relativePath: 'media/old.jpg')],
    );
    await _openSettings(tester);

    await tester.tap(find.text('导入备份'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('合并'));
    await pumpUntil(
      tester,
      () => find.text('将覆盖 1 条房源、1 条媒体，分组按名称合并。确定继续吗？').evaluate().isNotEmpty,
    );
    await tester.tap(find.text('确定'));
    await tester.pump();
    await pumpUntil(tester, () => find.text('导入完成').evaluate().isNotEmpty);

    expect(await _listingRows(tester, app), [(id: 1, name: '导入覆盖后的房源')]);
    final media = await _readTable(
      tester,
      app,
      (db) => db.select(db.mediaItems).get(),
    );
    expect(media.single.id, 1);
    expect(media.single.relativePath, 'media/new/cover.jpg');
    final groups = await _readTable(
      tester,
      app,
      (db) => db.select(db.groups).get(),
    );
    final byName = {for (final group in groups) group.name: group};
    expect(byName.keys.toSet(), {'海淀', '新分组'});
    expect(byName['海淀']!.id, groupId);
    expect(byName['新分组']!.id, isNot(groupId));
    final links = await _readTable(
      tester,
      app,
      (db) => db.select(db.listingGroups).get(),
    );
    expect(
      {for (final link in links) (link.listingId, link.groupId)},
      {(1, groupId), (1, byName['新分组']!.id)},
    );
    expect(
      File('${app.mediaDirectory.path}/media/old.jpg').existsSync(),
      isFalse,
    );
    expect(
      File('${app.mediaDirectory.path}/media/new/cover.jpg').readAsBytesSync(),
      [5, 5, 5],
    );
  });

  testWidgets('版本不兼容的导入包被拒绝并说明原因，原数据不变', (tester) async {
    final picker = FakeBackupFilePicker(
      nextFile: PickedBackupFile(
        name: 'backup.zip',
        bytes: _backupZip(
          formatVersion: 2,
          listings: [_listing(id: 9, name: '不该导入的房源')],
        ),
      ),
    );
    final app = await pumpRoostApp(tester, backupFilePicker: picker);
    await _seedListing(tester, app, name: '原有房源');
    await _openSettings(tester);

    await tester.tap(find.text('导入备份'));
    await tester.pumpAndSettle();

    expect(find.text('无法导入'), findsOneWidget);
    expect(find.text('备份文件版本不兼容：文件版本为 2，当前应用只支持版本 1。'), findsOneWidget);
    expect(await _listingRows(tester, app), [(id: 1, name: '原有房源')]);
    await tester.tap(find.text('确定'));
    await tester.pumpAndSettle();
    expect(find.text('无法导入'), findsNothing);
  });

  testWidgets('损坏的 ZIP 显示可读的失败提示', (tester) async {
    final picker = FakeBackupFilePicker(
      nextFile: PickedBackupFile(
        name: 'broken.zip',
        bytes: Uint8List.fromList([1, 2, 3, 4]),
      ),
    );
    await pumpRoostApp(tester, backupFilePicker: picker);
    await _openSettings(tester);

    await tester.tap(find.text('导入备份'));
    await tester.pumpAndSettle();

    expect(find.text('无法导入'), findsOneWidget);
    expect(find.text('无法读取导入文件：ZIP 文件已损坏或格式不正确。'), findsOneWidget);
  });

  testWidgets('用户取消选择文件时什么都不发生', (tester) async {
    final picker = FakeBackupFilePicker();
    final app = await pumpRoostApp(tester, backupFilePicker: picker);
    await _seedListing(tester, app, name: '原有房源');
    await _openSettings(tester);

    await tester.tap(find.text('导入备份'));
    await tester.pumpAndSettle();

    expect(picker.pickCalls, 1);
    expect(find.text('无法导入'), findsNothing);
    expect(find.text('整体覆盖'), findsNothing);
    expect(await _listingRows(tester, app), [(id: 1, name: '原有房源')]);
  });
}
