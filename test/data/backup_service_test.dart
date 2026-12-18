import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:drift/drift.dart' show OrderingTerm, Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:roost/data/backup/backup_models.dart';
import 'package:roost/data/backup/backup_service.dart';
import 'package:roost/data/database/app_database.dart';
import 'package:roost/data/media/media_file_store.dart';
import 'package:roost/data/repositories/listing_repository.dart';
import 'package:roost/domain/listing_enums.dart';

import '../support/media_fixtures.dart';

class _BackupFixture {
  _BackupFixture(this.db, this.root, this.store);

  final AppDatabase db;
  final Directory root;
  final MediaFileStore store;

  BackupService get service => BackupService(db, store);
}

Future<_BackupFixture> _createFixture(String name) async {
  final db = AppDatabase(NativeDatabase.memory());
  final root = await Directory.systemTemp.createTemp(name);
  final fixture = _BackupFixture(db, root, MediaFileStore(() async => root));
  addTearDown(() async {
    await db.close();
    if (await root.exists()) {
      await root.delete(recursive: true);
    }
  });
  return fixture;
}

class _AllTables {
  _AllTables({
    required this.listings,
    required this.extraFees,
    required this.sources,
    required this.appliances,
    required this.pros,
    required this.cons,
    required this.media,
    required this.groups,
    required this.listingGroups,
  });

  final List<Listing> listings;
  final List<ListingExtraFee> extraFees;
  final List<ListingSource> sources;
  final List<ListingAppliance> appliances;
  final List<ListingPro> pros;
  final List<ListingCon> cons;
  final List<MediaItem> media;
  final List<Group> groups;
  final List<ListingGroup> listingGroups;
}

Future<_AllTables> _readAllTables(AppDatabase db) async {
  return _AllTables(
    listings: await (db.select(
      db.listings,
    )..orderBy([(table) => OrderingTerm.asc(table.id)])).get(),
    extraFees: await (db.select(
      db.listingExtraFees,
    )..orderBy([(table) => OrderingTerm.asc(table.id)])).get(),
    sources: await (db.select(
      db.listingSources,
    )..orderBy([(table) => OrderingTerm.asc(table.id)])).get(),
    appliances: await (db.select(
      db.listingAppliances,
    )..orderBy([(table) => OrderingTerm.asc(table.id)])).get(),
    pros: await (db.select(
      db.listingPros,
    )..orderBy([(table) => OrderingTerm.asc(table.id)])).get(),
    cons: await (db.select(
      db.listingCons,
    )..orderBy([(table) => OrderingTerm.asc(table.id)])).get(),
    media: await (db.select(
      db.mediaItems,
    )..orderBy([(table) => OrderingTerm.asc(table.id)])).get(),
    groups: await (db.select(
      db.groups,
    )..orderBy([(table) => OrderingTerm.asc(table.id)])).get(),
    listingGroups: await (db.select(
      db.listingGroups,
    )..orderBy([(table) => OrderingTerm.asc(table.id)])).get(),
  );
}

final Map<String, Uint8List> _sourceMediaBytes = {
  'media/1/living.jpg': photoPngBytes,
  'media/1/living_thumb.jpg': thumbnailJpegBytes,
  'media/1/tour.mp4': Uint8List.fromList([0, 1, 2, 3, 4, 250, 255]),
  'media/1/tour_thumb.jpg': Uint8List.fromList([9, 8, 7]),
  'media/2/plan.png': Uint8List.fromList([5, 4, 3, 2, 1]),
};

/// 往库里写入覆盖全部字段的数据：9 张表都有内容，并写出对应的媒体文件。
Future<void> _seedFullSource(_BackupFixture fixture) async {
  final db = fixture.db;
  await db
      .into(db.listings)
      .insert(
        ListingsCompanion.insert(
          id: const Value(1),
          name: '中关村两居',
          createdAt: DateTime(2026, 5, 1, 9, 30, 15),
          updatedAt: DateTime(2026, 5, 2, 18, 45, 30),
          address: const Value('北京市海淀区中关村大街 1 号'),
          longitude: const Value(116.3168),
          latitude: const Value(39.9839),
          nearestDoorDistanceMeters: const Value(23),
          fullAddressText: const Value('北京市海淀区中关村街道中关村大街 1 号'),
          rentalType: const Value(RentalType.whole),
          landlordType: const Value(LandlordType.agency),
          viewingStatus: const Value(ViewingStatus.considering),
          viewingDate: Value(DateTime(2026, 5, 3)),
          landlordName: const Value('王经理'),
          landlordPhone: const Value('13800000000'),
          landlordWechat: const Value('wang_fang'),
          landlordContactNote: const Value('工作日晚上可看房'),
          buildingArea: const Value(68.5),
          layoutRooms: const Value(2),
          layoutHalls: const Value(1),
          layoutBathrooms: const Value(1),
          floor: const Value(12),
          totalFloors: const Value(18),
          hasElevator: const Value(true),
          orientation: const Value(Orientation.southeast),
          decorationLevel: const Value(DecorationLevel.refined),
          balcony: const Value(Balcony.enclosed),
          kitchenType: const Value(KitchenType.independent),
          bathroomCount: const Value(1),
          bathroomType: const Value(BathroomType.independent),
          bathroomWetDrySeparated: const Value(true),
          monthlyRent: const Value(5200.5),
          depositMonths: const Value(3),
          paymentCycleMonths: const Value(2),
          waterBillingMethod: const Value(BillingMethod.residential),
          waterUnitPrice: const Value(5.2),
          waterMonthlyEstimate: const Value(30.5),
          electricityBillingMethod: const Value(BillingMethod.commercial),
          electricityUnitPrice: const Value(1.2),
          electricityMonthlyEstimate: const Value(120.5),
          agencyFeeType: const Value(AgencyFeeType.ratio),
          agencyFeeValue: const Value(0.8),
          minLeaseMonths: const Value(12),
          availableFrom: Value(DateTime(2026, 6, 1)),
          daylightDayLevel: const Value(4),
          daylightDayLux: const Value(320.5),
          daylightDayNote: const Value('上午有阳光'),
          daylightNightLevel: const Value(2),
          daylightNightLux: const Value(15),
          daylightNightNote: const Value('夜间偏暗'),
          noiseDayLevel: const Value(3),
          noiseDayDb: const Value(55.5),
          noiseDayNote: const Value('临街'),
          noiseNightLevel: const Value(2),
          noiseNightDb: const Value(38),
          noiseNightNote: const Value('夜里安静'),
          hygieneLevel: const Value(5),
          hygieneNote: const Value('干净'),
          waterPressureLevel: const Value(4),
          waterPressureNote: const Value('稳定'),
          drainageLevel: const Value(3),
          drainageNote: const Value('稍慢'),
          landlordImpression: const Value('靠谱'),
          overallRating: const Value(8),
        ),
      );
  await db
      .into(db.listings)
      .insert(
        ListingsCompanion.insert(
          id: const Value(2),
          name: '只看过名称',
          createdAt: DateTime(2026, 1, 1, 8),
          updatedAt: DateTime(2026, 1, 2, 8),
          viewingStatus: const Value(ViewingStatus.toView),
        ),
      );

  await db
      .into(db.listingExtraFees)
      .insert(
        ListingExtraFeesCompanion.insert(
          id: const Value(7),
          listingId: 1,
          position: 0,
          name: '物业费',
          amount: const Value(180.5),
          period: const Value(FeePeriod.monthly),
        ),
      );
  await db
      .into(db.listingExtraFees)
      .insert(
        ListingExtraFeesCompanion.insert(
          id: const Value(8),
          listingId: 2,
          position: 0,
          name: '网费',
          amount: const Value(50),
          period: const Value(FeePeriod.monthly),
        ),
      );
  await db
      .into(db.listingExtraFees)
      .insert(
        ListingExtraFeesCompanion.insert(
          id: const Value(9),
          listingId: 1,
          position: 1,
          name: '取暖费',
        ),
      );

  await db
      .into(db.listingSources)
      .insert(
        ListingSourcesCompanion.insert(
          id: const Value(11),
          listingId: 1,
          position: 0,
          platform: const Value('贝壳'),
          linkOrNote: const Value('https://example.com/1'),
        ),
      );
  await db
      .into(db.listingSources)
      .insert(
        ListingSourcesCompanion.insert(
          id: const Value(12),
          listingId: 1,
          position: 1,
          linkOrNote: const Value('朋友介绍'),
        ),
      );
  await db
      .into(db.listingSources)
      .insert(
        ListingSourcesCompanion.insert(
          id: const Value(13),
          listingId: 2,
          position: 0,
          platform: const Value('链家'),
        ),
      );

  await db
      .into(db.listingAppliances)
      .insert(
        ListingAppliancesCompanion.insert(
          id: const Value(21),
          listingId: 1,
          position: 0,
          name: '空调',
          quantity: const Value(2),
        ),
      );
  await db
      .into(db.listingAppliances)
      .insert(
        ListingAppliancesCompanion.insert(
          id: const Value(22),
          listingId: 1,
          position: 1,
          name: '冰箱',
          quantity: const Value(1),
        ),
      );

  await db
      .into(db.listingPros)
      .insert(
        ListingProsCompanion.insert(
          id: const Value(31),
          listingId: 1,
          position: 0,
          content: '采光好',
        ),
      );
  await db
      .into(db.listingPros)
      .insert(
        ListingProsCompanion.insert(
          id: const Value(32),
          listingId: 1,
          position: 1,
          content: '楼层适中',
        ),
      );
  await db
      .into(db.listingPros)
      .insert(
        ListingProsCompanion.insert(
          id: const Value(33),
          listingId: 2,
          position: 0,
          content: '便宜',
        ),
      );

  await db
      .into(db.listingCons)
      .insert(
        ListingConsCompanion.insert(
          id: const Value(41),
          listingId: 1,
          position: 0,
          content: '临街吵',
        ),
      );

  await db
      .into(db.mediaItems)
      .insert(
        MediaItemsCompanion.insert(
          id: const Value(51),
          listingId: 1,
          position: 0,
          kind: MediaKind.photo,
          relativePath: 'media/1/living.jpg',
          thumbnailRelativePath: const Value('media/1/living_thumb.jpg'),
          isCover: const Value(true),
          spaceTags: const Value([SpaceTag.livingRoom, SpaceTag.balcony]),
          createdAt: DateTime(2026, 5, 1, 10),
        ),
      );
  await db
      .into(db.mediaItems)
      .insert(
        MediaItemsCompanion.insert(
          id: const Value(52),
          listingId: 1,
          position: 1,
          kind: MediaKind.video,
          relativePath: 'media/1/tour.mp4',
          thumbnailRelativePath: const Value('media/1/tour_thumb.jpg'),
          spaceTags: const Value(null),
          createdAt: DateTime(2026, 5, 1, 10, 5),
        ),
      );
  await db
      .into(db.mediaItems)
      .insert(
        MediaItemsCompanion.insert(
          id: const Value(53),
          listingId: 2,
          position: 0,
          kind: MediaKind.floorPlan,
          relativePath: 'media/2/plan.png',
          spaceTags: const Value([]),
          createdAt: DateTime(2026, 5, 1, 10, 10),
        ),
      );

  await db
      .into(db.groups)
      .insert(
        GroupsCompanion(
          id: const Value(61),
          name: const Value('海淀'),
          createdAt: Value(DateTime(2026, 4, 1)),
        ),
      );
  await db
      .into(db.groups)
      .insert(
        GroupsCompanion(
          id: const Value(62),
          name: const Value('预算 5000 以内'),
          createdAt: Value(DateTime(2026, 4, 2)),
        ),
      );
  await db
      .into(db.groups)
      .insert(
        GroupsCompanion(
          id: const Value(63),
          name: const Value('待复看'),
          createdAt: Value(DateTime(2026, 4, 3)),
        ),
      );

  await db
      .into(db.listingGroups)
      .insert(
        ListingGroupsCompanion.insert(
          id: const Value(71),
          listingId: 1,
          groupId: 61,
        ),
      );
  await db
      .into(db.listingGroups)
      .insert(
        ListingGroupsCompanion.insert(
          id: const Value(72),
          listingId: 1,
          groupId: 62,
        ),
      );
  await db
      .into(db.listingGroups)
      .insert(
        ListingGroupsCompanion.insert(
          id: const Value(73),
          listingId: 2,
          groupId: 61,
        ),
      );

  for (final entry in _sourceMediaBytes.entries) {
    await fixture.store.writeAt(entry.key, entry.value);
  }
}

Future<void> _seedOldTargetData(_BackupFixture fixture) async {
  final db = fixture.db;
  await db
      .into(db.listings)
      .insert(
        ListingsCompanion.insert(
          id: const Value(100),
          name: '旧房源',
          createdAt: DateTime(2020, 1, 1),
          updatedAt: DateTime(2020, 1, 2),
        ),
      );
  await db
      .into(db.groups)
      .insert(
        GroupsCompanion(
          id: const Value(200),
          name: const Value('旧分组'),
          createdAt: Value(DateTime(2020, 1, 1)),
        ),
      );
  await db
      .into(db.listingGroups)
      .insert(
        ListingGroupsCompanion.insert(
          id: const Value(400),
          listingId: 100,
          groupId: 200,
        ),
      );
  await db
      .into(db.mediaItems)
      .insert(
        MediaItemsCompanion.insert(
          id: const Value(300),
          listingId: 100,
          position: 0,
          kind: MediaKind.photo,
          relativePath: 'media/old.jpg',
          createdAt: DateTime(2020, 1, 1),
        ),
      );
  await fixture.store.writeAt('media/old.jpg', Uint8List.fromList([9, 9]));
  await fixture.store.writeAt('media/untracked.jpg', Uint8List.fromList([7]));
}

Uint8List _zipWithEntries(Map<String, List<int>> entries) {
  final archive = Archive();
  for (final entry in entries.entries) {
    archive.add(ArchiveFile.bytes(entry.key, entry.value));
  }
  return ZipEncoder().encodeBytes(archive);
}

Map<String, dynamic> _manifestOf(Uint8List zipBytes) {
  final archive = ZipDecoder().decodeBytes(zipBytes, verify: true);
  return jsonDecode(utf8.decode(archive.find('backup.json')!.content))
      as Map<String, dynamic>;
}

Uint8List _mutateZip(
  Uint8List zipBytes, {
  void Function(Map<String, dynamic> json)? changeManifest,
  Set<String> removeEntries = const {},
}) {
  final archive = ZipDecoder().decodeBytes(zipBytes, verify: true);
  final entries = <String, List<int>>{};
  for (final file in archive.files) {
    if (file.name == 'backup.json' || removeEntries.contains(file.name)) {
      continue;
    }
    entries[file.name] = file.content;
  }
  final json = jsonDecode(
    utf8.decode(archive.find('backup.json')!.content),
  ) as Map<String, dynamic>;
  changeManifest?.call(json);
  entries['backup.json'] = utf8.encode(jsonEncode(json));
  return _zipWithEntries(entries);
}

Future<void> _seedMergeTarget(_BackupFixture fixture) async {
  final db = fixture.db;
  await db
      .into(db.listings)
      .insert(
        ListingsCompanion.insert(
          id: const Value(1),
          name: '旧一号',
          createdAt: DateTime(2020, 1, 1),
          updatedAt: DateTime(2020, 1, 2),
        ),
      );
  await db
      .into(db.listings)
      .insert(
        ListingsCompanion.insert(
          id: const Value(2),
          name: '保留二号',
          createdAt: DateTime(2020, 2, 1),
          updatedAt: DateTime(2020, 2, 2),
          monthlyRent: const Value(3000),
        ),
      );
  await db
      .into(db.listingExtraFees)
      .insert(
        ListingExtraFeesCompanion.insert(
          id: const Value(5),
          listingId: 1,
          position: 0,
          name: '旧费用',
        ),
      );
  await db
      .into(db.listingExtraFees)
      .insert(
        ListingExtraFeesCompanion.insert(
          id: const Value(10),
          listingId: 2,
          position: 0,
          name: '二号费用',
        ),
      );
  await db
      .into(db.mediaItems)
      .insert(
        MediaItemsCompanion.insert(
          id: const Value(8),
          listingId: 1,
          position: 0,
          kind: MediaKind.photo,
          relativePath: 'media/old/one.jpg',
          thumbnailRelativePath: const Value('media/old/one_thumb.jpg'),
          createdAt: DateTime(2020, 1, 1, 10),
        ),
      );
  await db
      .into(db.mediaItems)
      .insert(
        MediaItemsCompanion.insert(
          id: const Value(9),
          listingId: 1,
          position: 1,
          kind: MediaKind.photo,
          relativePath: 'media/old/dropped.jpg',
          createdAt: DateTime(2020, 1, 1, 10, 5),
        ),
      );
  await db
      .into(db.mediaItems)
      .insert(
        MediaItemsCompanion.insert(
          id: const Value(20),
          listingId: 2,
          position: 0,
          kind: MediaKind.photo,
          relativePath: 'media/two/keep.jpg',
          createdAt: DateTime(2020, 2, 1, 10),
        ),
      );
  await db
      .into(db.groups)
      .insert(
        GroupsCompanion(
          id: const Value(1),
          name: const Value('海淀'),
          createdAt: Value(DateTime(2020, 1, 1)),
        ),
      );
  await db
      .into(db.groups)
      .insert(
        GroupsCompanion(
          id: const Value(2),
          name: const Value('预算'),
          createdAt: Value(DateTime(2020, 1, 2)),
        ),
      );
  await db
      .into(db.listingGroups)
      .insert(
        ListingGroupsCompanion.insert(
          id: const Value(80),
          listingId: 2,
          groupId: 1,
        ),
      );
  await db
      .into(db.listingGroups)
      .insert(
        ListingGroupsCompanion.insert(
          id: const Value(81),
          listingId: 2,
          groupId: 2,
        ),
      );
  await db
      .into(db.listingGroups)
      .insert(
        ListingGroupsCompanion.insert(
          id: const Value(82),
          listingId: 1,
          groupId: 2,
        ),
      );
  await fixture.store.writeAt(
    'media/old/one.jpg',
    Uint8List.fromList([1, 1, 1]),
  );
  await fixture.store.writeAt(
    'media/old/one_thumb.jpg',
    Uint8List.fromList([1, 1]),
  );
  await fixture.store.writeAt(
    'media/old/dropped.jpg',
    Uint8List.fromList([1, 2]),
  );
  await fixture.store.writeAt(
    'media/two/keep.jpg',
    Uint8List.fromList([2, 2, 2]),
  );
}

Future<void> _seedMergeSource(_BackupFixture fixture) async {
  final db = fixture.db;
  await db
      .into(db.listings)
      .insert(
        ListingsCompanion.insert(
          id: const Value(1),
          name: '新一号',
          createdAt: DateTime(2026, 6, 1, 9),
          updatedAt: DateTime(2026, 6, 2, 9),
          viewingStatus: const Value(ViewingStatus.viewed),
          monthlyRent: const Value(2000),
        ),
      );
  await db
      .into(db.listings)
      .insert(
        ListingsCompanion.insert(
          id: const Value(3),
          name: '新增三号',
          createdAt: DateTime(2026, 6, 3, 9),
          updatedAt: DateTime(2026, 6, 4, 9),
        ),
      );
  await db
      .into(db.listingExtraFees)
      .insert(
        ListingExtraFeesCompanion.insert(
          id: const Value(10),
          listingId: 1,
          position: 0,
          name: '新费用',
          amount: const Value(99.5),
          period: const Value(FeePeriod.quarterly),
        ),
      );
  await db
      .into(db.listingExtraFees)
      .insert(
        ListingExtraFeesCompanion.insert(
          id: const Value(11),
          listingId: 3,
          position: 0,
          name: '三号费用',
        ),
      );
  await db
      .into(db.mediaItems)
      .insert(
        MediaItemsCompanion.insert(
          id: const Value(8),
          listingId: 1,
          position: 0,
          kind: MediaKind.photo,
          relativePath: 'media/new/conflict.jpg',
          thumbnailRelativePath: const Value('media/new/conflict_thumb.jpg'),
          isCover: const Value(true),
          spaceTags: const Value([SpaceTag.bedroom]),
          createdAt: DateTime(2026, 6, 1, 10),
        ),
      );
  await db
      .into(db.mediaItems)
      .insert(
        MediaItemsCompanion.insert(
          id: const Value(20),
          listingId: 3,
          position: 0,
          kind: MediaKind.photo,
          relativePath: 'media/three/moved.jpg',
          createdAt: DateTime(2026, 6, 3, 10),
        ),
      );
  await db
      .into(db.groups)
      .insert(
        GroupsCompanion(
          id: const Value(2),
          name: const Value('新分组'),
          createdAt: Value(DateTime(2026, 5, 1)),
        ),
      );
  await db
      .into(db.groups)
      .insert(
        GroupsCompanion(
          id: const Value(5),
          name: const Value('海淀'),
          createdAt: Value(DateTime(2026, 5, 2)),
        ),
      );
  await db
      .into(db.groups)
      .insert(
        GroupsCompanion(
          id: const Value(7),
          name: const Value('待复看'),
          createdAt: Value(DateTime(2026, 5, 3)),
        ),
      );
  await db
      .into(db.listingGroups)
      .insert(
        ListingGroupsCompanion.insert(
          id: const Value(81),
          listingId: 1,
          groupId: 5,
        ),
      );
  await db
      .into(db.listingGroups)
      .insert(
        ListingGroupsCompanion.insert(
          id: const Value(72),
          listingId: 1,
          groupId: 2,
        ),
      );
  await db
      .into(db.listingGroups)
      .insert(
        ListingGroupsCompanion.insert(
          id: const Value(73),
          listingId: 3,
          groupId: 5,
        ),
      );
  await db
      .into(db.listingGroups)
      .insert(
        ListingGroupsCompanion.insert(
          id: const Value(74),
          listingId: 3,
          groupId: 7,
        ),
      );
  await fixture.store.writeAt(
    'media/new/conflict.jpg',
    Uint8List.fromList([4, 4, 4]),
  );
  await fixture.store.writeAt(
    'media/new/conflict_thumb.jpg',
    Uint8List.fromList([4, 4]),
  );
  await fixture.store.writeAt(
    'media/three/moved.jpg',
    Uint8List.fromList([3, 3, 3]),
  );
}

void main() {
  test('导出 ZIP 包含带版本号的 JSON（枚举用自定义 key）和全部媒体文件', () async {
    final source = await _createFixture('roost_backup_source');
    await _seedFullSource(source);

    final zipBytes = await source.service.exportZip();
    final archive = ZipDecoder().decodeBytes(zipBytes, verify: true);

    final manifest = archive.find('backup.json');
    expect(manifest, isNotNull);
    final json =
        jsonDecode(utf8.decode(manifest!.content)) as Map<String, dynamic>;
    expect(json['formatVersion'], backupFormatVersion);
    expect(json['formatVersion'], 1);

    final listings = (json['listings'] as List<dynamic>)
        .cast<Map<String, dynamic>>();
    final full = listings.singleWhere((item) => item['id'] == 1);
    expect(full['rentalType'], 'whole');
    expect(full['landlordType'], 'agency');
    expect(full['viewingStatus'], 'considering');
    expect(full['orientation'], 'southeast');
    expect(full['decorationLevel'], 'refined');
    expect(full['balcony'], 'enclosed');
    expect(full['kitchenType'], 'independent');
    expect(full['bathroomType'], 'independent');
    expect(full['waterBillingMethod'], 'residential');
    expect(full['electricityBillingMethod'], 'commercial');
    expect(full['agencyFeeType'], 'ratio');
    expect(full['viewingDate'], '2026-05-03T00:00:00.000');

    final extraFees = (json['extraFees'] as List<dynamic>)
        .cast<Map<String, dynamic>>();
    expect(
      extraFees.singleWhere((item) => item['id'] == 7)['period'],
      'monthly',
    );
    expect(extraFees.singleWhere((item) => item['id'] == 9)['period'], isNull);

    final media = (json['media'] as List<dynamic>).cast<Map<String, dynamic>>();
    expect(media.singleWhere((item) => item['id'] == 51)['spaceTags'], [
      'livingRoom',
      'balcony',
    ]);
    expect(media.singleWhere((item) => item['id'] == 52)['spaceTags'], isNull);
    expect(media.singleWhere((item) => item['id'] == 53)['spaceTags'], isEmpty);
    expect(media.singleWhere((item) => item['id'] == 52)['kind'], 'video');

    expect(archive.files.length, 1 + _sourceMediaBytes.length);
    for (final entry in _sourceMediaBytes.entries) {
      final file = archive.find(entry.key);
      expect(file, isNotNull, reason: entry.key);
      expect(file!.content, entry.value, reason: entry.key);
    }
  });

  test('整体覆盖导入后 9 张表的字段、id、时间戳与关联都和导出时一致，媒体字节一致', () async {
    final source = await _createFixture('roost_backup_roundtrip_src');
    await _seedFullSource(source);
    final expected = await _readAllTables(source.db);
    final zipBytes = await source.service.exportZip();

    final target = await _createFixture('roost_backup_roundtrip_dst');
    await _seedOldTargetData(target);

    final package = target.service.decodeZip(zipBytes);
    await target.service.importPackage(
      package,
      mode: BackupImportMode.replaceAll,
    );

    final actual = await _readAllTables(target.db);
    expect(actual.listings, expected.listings);
    expect(actual.extraFees, expected.extraFees);
    expect(actual.sources, expected.sources);
    expect(actual.appliances, expected.appliances);
    expect(actual.pros, expected.pros);
    expect(actual.cons, expected.cons);
    expect(actual.media.length, expected.media.length);
    for (var i = 0; i < expected.media.length; i++) {
      final item = expected.media[i];
      final copy = actual.media[i];
      expect(copy.id, item.id);
      expect(copy.listingId, item.listingId);
      expect(copy.position, item.position);
      expect(copy.kind, item.kind);
      expect(copy.relativePath, item.relativePath);
      expect(copy.thumbnailRelativePath, item.thumbnailRelativePath);
      expect(copy.isCover, item.isCover);
      expect(copy.spaceTags, item.spaceTags);
      expect(copy.createdAt, item.createdAt);
    }
    expect(actual.groups, expected.groups);
    expect(actual.listingGroups, expected.listingGroups);

    for (final entry in _sourceMediaBytes.entries) {
      expect(
        await target.store.readBytes(entry.key),
        entry.value,
        reason: entry.key,
      );
    }
    expect(File('${target.root.path}/media/old.jpg').existsSync(), isFalse);
    expect(
      File('${target.root.path}/media/untracked.jpg').existsSync(),
      isFalse,
    );
  });

  test('版本不兼容的导入包被拒绝并说明原因，原数据不变', () async {
    final source = await _createFixture('roost_backup_version_src');
    await _seedFullSource(source);
    final zip = await source.service.exportZip();

    final target = await _createFixture('roost_backup_version_dst');
    await _seedOldTargetData(target);
    final before = await _readAllTables(target.db);
    final oldBytes = await target.store.readBytes('media/old.jpg');

    for (final version in [0, 2, 999]) {
      final badZip = _mutateZip(
        zip,
        changeManifest: (json) => json['formatVersion'] = version,
      );
      expect(
        () => target.service.decodeZip(badZip),
        throwsA(
          isA<BackupImportException>()
              .having(
                (error) => error.kind,
                'kind',
                BackupImportErrorKind.unsupportedVersion,
              )
              .having((error) => error.foundVersion, 'foundVersion', version),
        ),
      );
    }

    final package = target.service.decodeZip(zip);
    final mismatched = BackupPackage(
      payload: package.payload.copyWith(formatVersion: 2),
      mediaFiles: package.mediaFiles,
    );
    await expectLater(
      target.service.importPackage(
        mismatched,
        mode: BackupImportMode.replaceAll,
      ),
      throwsA(isA<BackupImportException>()),
    );

    final after = await _readAllTables(target.db);
    expect(after.listings, before.listings);
    expect(after.groups, before.groups);
    expect(after.listingGroups, before.listingGroups);
    expect(await target.store.readBytes('media/old.jpg'), oldBytes);
  });

  test('损坏 ZIP、缺清单、非法条目名、清单损坏、未知枚举、缺媒体与孤儿关联都被拒绝', () async {
    final source = await _createFixture('roost_backup_invalid_src');
    await _seedFullSource(source);
    final zip = await source.service.exportZip();
    final manifest = _manifestOf(zip);

    Matcher importError(BackupImportErrorKind kind) => throwsA(
      isA<BackupImportException>().having((error) => error.kind, 'kind', kind),
    );

    expect(
      () => source.service.decodeZip(Uint8List.fromList([1, 2, 3, 4])),
      importError(BackupImportErrorKind.corruptedZip),
    );

    expect(
      () => source.service.decodeZip(
        _zipWithEntries({
          'media/a.jpg': [1, 2],
        }),
      ),
      importError(BackupImportErrorKind.missingManifest),
    );

    expect(
      () => source.service.decodeZip(
        _zipWithEntries({'backup.json': utf8.encode('not json')}),
      ),
      importError(BackupImportErrorKind.invalidManifest),
    );
    expect(
      () => source.service.decodeZip(
        _zipWithEntries({
          'backup.json': utf8.encode(jsonEncode({'exportedAt': 'x'})),
        }),
      ),
      importError(BackupImportErrorKind.invalidManifest),
    );

    for (final name in [
      '../evil.txt',
      '/abs.txt',
      'C:/evil.txt',
      'media/../evil.txt',
      'media\\..\\evil.txt',
      'media/ok/../../x.jpg',
      'other.txt',
    ]) {
      final badZip = _zipWithEntries({
        name: [1],
        'backup.json': utf8.encode(jsonEncode(manifest)),
      });
      expect(
        () => source.service.decodeZip(badZip),
        throwsA(
          isA<BackupImportException>().having(
            (error) => error.kind,
            'kind',
            BackupImportErrorKind.invalidEntryName,
          ),
        ),
        reason: name,
      );
    }

    final unknownEnum = _mutateZip(
      zip,
      changeManifest: (json) {
        final listing =
            (json['listings'] as List).first as Map<String, dynamic>;
        listing['rentalType'] = 'notAKey';
      },
    );
    expect(
      () => source.service.decodeZip(unknownEnum),
      importError(BackupImportErrorKind.invalidData),
    );

    final orphanLink = _mutateZip(
      zip,
      changeManifest: (json) {
        (json['listingGroups'] as List).add({
          'id': 999,
          'listingId': 1,
          'groupId': 999,
        });
      },
    );
    expect(
      () => source.service.decodeZip(orphanLink),
      importError(BackupImportErrorKind.invalidData),
    );

    final unsafeMediaPath = _mutateZip(
      zip,
      changeManifest: (json) {
        final media = (json['media'] as List).first as Map<String, dynamic>;
        media['relativePath'] = '../secret.jpg';
      },
    );
    expect(
      () => source.service.decodeZip(unsafeMediaPath),
      importError(BackupImportErrorKind.invalidData),
    );

    final missingMedia = _mutateZip(zip, removeEntries: {'media/1/tour.mp4'});
    expect(
      () => source.service.decodeZip(missingMedia),
      throwsA(
        isA<BackupImportException>()
            .having(
              (error) => error.kind,
              'kind',
              BackupImportErrorKind.missingMedia,
            )
            .having((error) => error.detail, 'detail', 'media/1/tour.mp4'),
      ),
    );
  });

  test('导出时媒体文件缺失会失败，不生成不完整备份', () async {
    final source = await _createFixture('roost_backup_missing_file');
    await _seedFullSource(source);
    File('${source.root.path}/media/1/tour.mp4').deleteSync();

    await expectLater(
      source.service.exportZip(),
      throwsA(isA<BackupExportException>()),
    );
  });

  test('合并导入按 ID 覆盖房源和媒体、重名分组按名称合并并重指关联，覆盖计数准确', () async {
    final source = await _createFixture('roost_backup_merge_src');
    await _seedMergeSource(source);
    final zip = await source.service.exportZip();

    final target = await _createFixture('roost_backup_merge_dst');
    await _seedMergeTarget(target);
    final before = await _readAllTables(target.db);

    final package = target.service.decodeZip(zip);
    final preview = await target.service.previewMerge(package);
    expect(preview.overwrittenListingCount, 1);
    expect(preview.overwrittenMediaCount, 2);

    final afterPreview = await _readAllTables(target.db);
    expect(afterPreview.listings, before.listings);
    expect(afterPreview.groups, before.groups);

    await target.service.importPackage(package, mode: BackupImportMode.merge);

    final tables = await _readAllTables(target.db);
    final listings = {for (final item in tables.listings) item.id: item};
    expect(listings.keys.toSet(), {1, 2, 3});
    expect(listings[1]!.name, '新一号');
    expect(listings[1]!.monthlyRent, 2000);
    expect(listings[1]!.viewingStatus, ViewingStatus.viewed);
    expect(listings[1]!.createdAt, DateTime(2026, 6, 1, 9));
    expect(listings[1]!.updatedAt, DateTime(2026, 6, 2, 9));
    expect(listings[2]!.name, '保留二号');
    expect(listings[2]!.monthlyRent, 3000);
    expect(listings[3]!.name, '新增三号');

    final fees = {for (final fee in tables.extraFees) fee.listingId: fee};
    expect(fees.length, 3);
    expect(fees[2]!.id, 10);
    expect(fees[2]!.name, '二号费用');
    expect(fees[3]!.id, 11);
    expect(fees[3]!.name, '三号费用');
    final listingOneFee = tables.extraFees.singleWhere(
      (fee) => fee.listingId == 1,
    );
    expect(listingOneFee.name, '新费用');
    expect(listingOneFee.id, isNot(10));
    expect(listingOneFee.amount, 99.5);
    expect(listingOneFee.period, FeePeriod.quarterly);

    expect(tables.media.map((item) => item.id).toSet(), {8, 20});
    final mediaEight = tables.media.singleWhere((item) => item.id == 8);
    expect(mediaEight.listingId, 1);
    expect(mediaEight.relativePath, 'media/new/conflict.jpg');
    expect(mediaEight.spaceTags, [SpaceTag.bedroom]);
    final mediaTwenty = tables.media.singleWhere((item) => item.id == 20);
    expect(mediaTwenty.listingId, 3);
    expect(mediaTwenty.relativePath, 'media/three/moved.jpg');
    expect(tables.media.where((item) => item.listingId == 2), isEmpty);

    final groups = {for (final group in tables.groups) group.name: group};
    expect(groups.keys.toSet(), {'海淀', '预算', '待复看', '新分组'});
    expect(groups['海淀']!.id, 1);
    expect(groups['海淀']!.createdAt, DateTime(2020, 1, 1));
    expect(groups['预算']!.id, 2);
    expect(groups['预算']!.createdAt, DateTime(2020, 1, 2));
    expect(groups['待复看']!.id, 7);
    expect(groups['新分组']!.id, isNot(2));
    expect(groups['新分组']!.id, isNot(1));
    expect(groups['新分组']!.createdAt, DateTime(2026, 5, 1));

    final pairs = {
      for (final link in tables.listingGroups) (link.listingId, link.groupId),
    };
    expect(pairs, {(1, 1), (1, 8), (2, 1), (2, 2), (3, 1), (3, 7)});
    expect(tables.listingGroups.length, 6);
    final listingTwoLinks = tables.listingGroups
        .where((link) => link.listingId == 2)
        .toList();
    expect(listingTwoLinks.map((link) => link.id).toSet(), {80, 81});

    expect(await target.store.readBytes('media/new/conflict.jpg'), [4, 4, 4]);
    expect(await target.store.readBytes('media/new/conflict_thumb.jpg'), [
      4,
      4,
    ]);
    expect(await target.store.readBytes('media/three/moved.jpg'), [3, 3, 3]);
    for (final stale in [
      'media/old/one.jpg',
      'media/old/one_thumb.jpg',
      'media/old/dropped.jpg',
      'media/two/keep.jpg',
    ]) {
      expect(
        File('${target.root.path}/$stale').existsSync(),
        isFalse,
        reason: stale,
      );
    }
  });

  test('合并导入没有冲突时覆盖计数为 0，只追加数据并按名称复用已有分组', () async {
    final target = await _createFixture('roost_backup_merge_clean_dst');
    final targetDb = target.db;
    await targetDb
        .into(targetDb.listings)
        .insert(
          ListingsCompanion.insert(
            id: const Value(1),
            name: '原有',
            createdAt: DateTime(2020, 1, 1),
            updatedAt: DateTime(2020, 1, 2),
          ),
        );
    await targetDb
        .into(targetDb.groups)
        .insert(
          GroupsCompanion(
            id: const Value(1),
            name: const Value('海淀'),
            createdAt: Value(DateTime(2020, 1, 1)),
          ),
        );
    await targetDb
        .into(targetDb.mediaItems)
        .insert(
          MediaItemsCompanion.insert(
            id: const Value(1),
            listingId: 1,
            position: 0,
            kind: MediaKind.photo,
            relativePath: 'media/old.jpg',
            createdAt: DateTime(2020, 1, 2),
          ),
        );
    await targetDb
        .into(targetDb.listingGroups)
        .insert(
          ListingGroupsCompanion.insert(
            id: const Value(1),
            listingId: 1,
            groupId: 1,
          ),
        );
    await target.store.writeAt('media/old.jpg', Uint8List.fromList([1]));

    final source = await _createFixture('roost_backup_merge_clean_src');
    final sourceDb = source.db;
    await sourceDb
        .into(sourceDb.listings)
        .insert(
          ListingsCompanion.insert(
            id: const Value(2),
            name: '导入',
            createdAt: DateTime(2026, 1, 1),
            updatedAt: DateTime(2026, 1, 2),
          ),
        );
    await sourceDb
        .into(sourceDb.groups)
        .insert(
          GroupsCompanion(
            id: const Value(5),
            name: const Value('海淀'),
            createdAt: Value(DateTime(2026, 1, 3)),
          ),
        );
    await sourceDb
        .into(sourceDb.groups)
        .insert(
          GroupsCompanion(
            id: const Value(6),
            name: const Value('新增'),
            createdAt: Value(DateTime(2026, 1, 4)),
          ),
        );
    await sourceDb
        .into(sourceDb.mediaItems)
        .insert(
          MediaItemsCompanion.insert(
            id: const Value(2),
            listingId: 2,
            position: 0,
            kind: MediaKind.photo,
            relativePath: 'media/new.jpg',
            createdAt: DateTime(2026, 1, 5),
          ),
        );
    await sourceDb
        .into(sourceDb.listingGroups)
        .insert(
          ListingGroupsCompanion.insert(
            id: const Value(10),
            listingId: 2,
            groupId: 5,
          ),
        );
    await sourceDb
        .into(sourceDb.listingGroups)
        .insert(
          ListingGroupsCompanion.insert(
            id: const Value(11),
            listingId: 2,
            groupId: 6,
          ),
        );
    await source.store.writeAt('media/new.jpg', Uint8List.fromList([2]));

    final zip = await source.service.exportZip();
    final package = target.service.decodeZip(zip);
    final preview = await target.service.previewMerge(package);
    expect(preview.overwrittenListingCount, 0);
    expect(preview.overwrittenMediaCount, 0);

    await target.service.importPackage(package, mode: BackupImportMode.merge);

    final tables = await _readAllTables(target.db);
    expect(tables.listings.map((item) => item.id).toSet(), {1, 2});
    expect(tables.media.map((item) => item.id).toSet(), {1, 2});
    final groups = {for (final group in tables.groups) group.name: group};
    expect(groups.keys.toSet(), {'海淀', '新增'});
    expect(groups['海淀']!.id, 1);
    expect(groups['海淀']!.createdAt, DateTime(2020, 1, 1));
    expect(groups['新增']!.id, 6);
    final pairs = {
      for (final link in tables.listingGroups) (link.listingId, link.groupId),
    };
    expect(pairs, {(1, 1), (2, 1), (2, 6)});
    expect(await target.store.readBytes('media/old.jpg'), [1]);
    expect(await target.store.readBytes('media/new.jpg'), [2]);
  });

  test('整体覆盖导入保留原 id 后，后续新建记录不会与导入的 id 冲突', () async {
    final source = await _createFixture('roost_backup_seq_src');
    await _seedFullSource(source);
    final zip = await source.service.exportZip();
    final target = await _createFixture('roost_backup_seq_dst');
    final package = target.service.decodeZip(zip);
    await target.service.importPackage(
      package,
      mode: BackupImportMode.replaceAll,
    );
    final repository = ListingRepository(target.db);
    final newListingId = await repository.saveListing(
      ListingDraft(name: '导入后新建'),
    );
    expect(newListingId, greaterThan(2));
    final newGroupId = await repository.createGroup('导入后新建分组');
    expect(newGroupId, greaterThan(63));
  });
}
