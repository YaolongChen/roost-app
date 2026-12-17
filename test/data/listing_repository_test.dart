import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:roost/data/database/app_database.dart';
import 'package:roost/data/repositories/listing_repository.dart';
import 'package:roost/domain/listing_enums.dart';

void main() {
  late AppDatabase db;
  late ListingRepository repository;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    repository = ListingRepository(db);
  });

  tearDown(() async {
    await db.close();
  });

  test('只填名称保存的房源，读回来名称一致、看房状态是待看、子清单为空', () async {
    final id = await repository.saveListing(ListingDraft(name: '阳光里两居'));

    final detail = await repository.getListing(id);

    expect(detail, isNotNull);
    expect(detail!.listing.name, '阳光里两居');
    expect(detail.listing.viewingStatus, ViewingStatus.toView);
    expect(detail.extraFees, isEmpty);
    expect(detail.sources, isEmpty);
    expect(detail.appliances, isEmpty);
    expect(detail.pros, isEmpty);
    expect(detail.cons, isEmpty);
    expect(detail.media, isEmpty);
    expect(detail.groups, isEmpty);
  });

  test('未填的字段读回来是空，不是 0 或空串', () async {
    final id = await repository.saveListing(ListingDraft(name: '只填了名称'));

    final listing = (await repository.getListing(id))!.listing;

    expect(listing.address, isNull);
    expect(listing.longitude, isNull);
    expect(listing.monthlyRent, isNull);
    expect(listing.buildingArea, isNull);
    expect(listing.layoutRooms, isNull);
    expect(listing.hasElevator, isNull);
    expect(listing.rentalType, isNull);
    expect(listing.viewingDate, isNull);
    expect(listing.overallRating, isNull);
    expect(listing.landlordImpression, isNull);
  });

  test('五个分区的全部字段和子清单写入后读出一致', () async {
    final viewingDate = DateTime(2026, 3, 14);
    final availableFrom = DateTime(2026, 4, 1);
    final firstGroup = await repository.createGroup('海淀');
    final secondGroup = await repository.createGroup('预算 5000 以内');

    final id = await repository.saveListing(
      ListingDraft(
        name: '中关村两居',
        address: '北京市海淀区中关村大街 1 号',
        longitude: 116.3168,
        latitude: 39.9839,
        nearestDoorDistanceMeters: 23,
        fullAddressText: '北京市海淀区中关村街道中关村大街 1 号',
        rentalType: RentalType.whole,
        landlordType: LandlordType.agency,
        viewingStatus: ViewingStatus.considering,
        viewingDate: viewingDate,
        landlordName: '王经理',
        landlordPhone: '13800000000',
        landlordWechat: 'wang_fang',
        landlordContactNote: '工作日晚上可看房',
        buildingArea: 68.5,
        layoutRooms: 2,
        layoutHalls: 1,
        layoutBathrooms: 1,
        floor: 12,
        totalFloors: 18,
        hasElevator: true,
        orientation: Orientation.southeast,
        decorationLevel: DecorationLevel.refined,
        balcony: Balcony.enclosed,
        kitchenType: KitchenType.independent,
        bathroomCount: 1,
        bathroomType: BathroomType.independent,
        bathroomWetDrySeparated: true,
        monthlyRent: 5200,
        depositMonths: 1,
        paymentCycleMonths: 3,
        waterBillingMethod: BillingMethod.residential,
        waterUnitPrice: 5,
        waterMonthlyEstimate: 60,
        electricityBillingMethod: BillingMethod.commercial,
        electricityUnitPrice: 1.2,
        electricityMonthlyEstimate: 180,
        agencyFeeType: AgencyFeeType.ratio,
        agencyFeeValue: 0.5,
        minLeaseMonths: 12,
        availableFrom: availableFrom,
        daylightDayLevel: 4,
        daylightDayLux: 320.5,
        daylightDayNote: '下午有直射光',
        daylightNightLevel: 2,
        daylightNightLux: 35,
        daylightNightNote: '路灯偏暗',
        noiseDayLevel: 3,
        noiseDayDb: 52.5,
        noiseDayNote: '临主路',
        noiseNightLevel: 5,
        noiseNightDb: 68,
        noiseNightNote: '夜间车流明显',
        hygieneLevel: 4,
        hygieneNote: '厨房油渍少',
        waterPressureLevel: 3,
        waterPressureNote: '顶层水压一般',
        drainageLevel: 5,
        drainageNote: '下水通畅',
        landlordImpression: '说话直接，维修响应快',
        overallRating: 8,
        extraFees: [
          ExtraFeeDraft(name: '物业费', amount: 180, period: FeePeriod.monthly),
          ExtraFeeDraft(name: '取暖费', amount: 2400, period: FeePeriod.yearly),
          ExtraFeeDraft(name: '宽带初装', amount: 300, period: FeePeriod.oneTime),
        ],
        sources: [
          ListingSourceDraft(
            platform: '贝壳',
            linkOrNote: 'https://example.com/1',
          ),
          ListingSourceDraft(platform: '小红书', linkOrNote: '房东直发'),
        ],
        appliances: [
          ApplianceDraft(name: '空调', quantity: 2),
          ApplianceDraft(name: '洗衣机', quantity: 1),
          ApplianceDraft(name: '烘干机'),
        ],
        pros: ['采光好', '离地铁近'],
        cons: ['夜间噪音大', '没有独立储物间'],
        media: [
          MediaDraft(
            kind: MediaKind.photo,
            relativePath: 'media/1/living.jpg',
            isCover: true,
            spaceTags: [SpaceTag.livingRoom, SpaceTag.balcony],
          ),
          MediaDraft(
            kind: MediaKind.photo,
            relativePath: 'media/1/bedroom.jpg',
          ),
          MediaDraft(
            kind: MediaKind.video,
            relativePath: 'media/1/tour.mp4',
            thumbnailRelativePath: 'media/1/tour_thumb.jpg',
          ),
          MediaDraft(
            kind: MediaKind.floorPlan,
            relativePath: 'media/1/plan.png',
          ),
        ],
        groupIds: [firstGroup, secondGroup],
      ),
    );

    final detail = (await repository.getListing(id))!;
    final listing = detail.listing;

    // 基础概况与区位
    expect(listing.name, '中关村两居');
    expect(listing.address, '北京市海淀区中关村大街 1 号');
    expect(listing.longitude, 116.3168);
    expect(listing.latitude, 39.9839);
    expect(listing.nearestDoorDistanceMeters, 23);
    expect(listing.fullAddressText, '北京市海淀区中关村街道中关村大街 1 号');
    expect(listing.rentalType, RentalType.whole);
    expect(listing.landlordType, LandlordType.agency);
    expect(listing.viewingStatus, ViewingStatus.considering);
    expect(listing.viewingDate, viewingDate);
    expect(listing.landlordName, '王经理');
    expect(listing.landlordPhone, '13800000000');
    expect(listing.landlordWechat, 'wang_fang');
    expect(listing.landlordContactNote, '工作日晚上可看房');

    // 房屋物理参数
    expect(listing.buildingArea, 68.5);
    expect(listing.layoutRooms, 2);
    expect(listing.layoutHalls, 1);
    expect(listing.layoutBathrooms, 1);
    expect(listing.floor, 12);
    expect(listing.totalFloors, 18);
    expect(listing.hasElevator, isTrue);
    expect(listing.orientation, Orientation.southeast);
    expect(listing.decorationLevel, DecorationLevel.refined);
    expect(listing.balcony, Balcony.enclosed);
    expect(listing.kitchenType, KitchenType.independent);
    expect(listing.bathroomCount, 1);
    expect(listing.bathroomType, BathroomType.independent);
    expect(listing.bathroomWetDrySeparated, isTrue);

    // 费用与租约条款
    expect(listing.monthlyRent, 5200);
    expect(listing.depositMonths, 1);
    expect(listing.paymentCycleMonths, 3);
    expect(listing.waterBillingMethod, BillingMethod.residential);
    expect(listing.waterUnitPrice, 5);
    expect(listing.waterMonthlyEstimate, 60);
    expect(listing.electricityBillingMethod, BillingMethod.commercial);
    expect(listing.electricityUnitPrice, 1.2);
    expect(listing.electricityMonthlyEstimate, 180);
    expect(listing.agencyFeeType, AgencyFeeType.ratio);
    expect(listing.agencyFeeValue, 0.5);
    expect(listing.minLeaseMonths, 12);
    expect(listing.availableFrom, availableFrom);

    // 室内配置与现场验房
    expect(listing.daylightDayLevel, 4);
    expect(listing.daylightDayLux, 320.5);
    expect(listing.daylightDayNote, '下午有直射光');
    expect(listing.daylightNightLevel, 2);
    expect(listing.daylightNightLux, 35);
    expect(listing.daylightNightNote, '路灯偏暗');
    expect(listing.noiseDayLevel, 3);
    expect(listing.noiseDayDb, 52.5);
    expect(listing.noiseDayNote, '临主路');
    expect(listing.noiseNightLevel, 5);
    expect(listing.noiseNightDb, 68);
    expect(listing.noiseNightNote, '夜间车流明显');
    expect(listing.hygieneLevel, 4);
    expect(listing.hygieneNote, '厨房油渍少');
    expect(listing.waterPressureLevel, 3);
    expect(listing.waterPressureNote, '顶层水压一般');
    expect(listing.drainageLevel, 5);
    expect(listing.drainageNote, '下水通畅');

    // 多媒体与主观决策
    expect(listing.landlordImpression, '说话直接，维修响应快');
    expect(listing.overallRating, 8);

    // 子清单按录入顺序读回
    expect(
      [for (final fee in detail.extraFees) fee.name],
      ['物业费', '取暖费', '宽带初装'],
    );
    expect(detail.extraFees[0].amount, 180);
    expect(detail.extraFees[0].period, FeePeriod.monthly);
    expect(detail.extraFees[1].amount, 2400);
    expect(detail.extraFees[1].period, FeePeriod.yearly);
    expect(detail.extraFees[2].amount, 300);
    expect(detail.extraFees[2].period, FeePeriod.oneTime);

    expect(
      [for (final source in detail.sources) source.platform],
      ['贝壳', '小红书'],
    );
    expect(detail.sources[0].linkOrNote, 'https://example.com/1');
    expect(detail.sources[1].linkOrNote, '房东直发');

    expect(
      [for (final appliance in detail.appliances) appliance.name],
      ['空调', '洗衣机', '烘干机'],
    );
    expect(detail.appliances[0].quantity, 2);
    expect(detail.appliances[1].quantity, 1);
    expect(detail.appliances[2].quantity, 1);

    expect([for (final pro in detail.pros) pro.content], ['采光好', '离地铁近']);
    expect([for (final con in detail.cons) con.content], ['夜间噪音大', '没有独立储物间']);

    expect(
      [for (final item in detail.media) item.kind],
      [MediaKind.photo, MediaKind.photo, MediaKind.video, MediaKind.floorPlan],
    );
    expect(detail.media[0].relativePath, 'media/1/living.jpg');
    expect(detail.media[0].isCover, isTrue);
    expect(detail.media[0].spaceTags, [SpaceTag.livingRoom, SpaceTag.balcony]);
    expect(detail.media[1].isCover, isFalse);
    expect(detail.media[1].spaceTags, isNull);
    expect(detail.media[2].relativePath, 'media/1/tour.mp4');
    expect(detail.media[2].thumbnailRelativePath, 'media/1/tour_thumb.jpg');
    expect(detail.media[3].relativePath, 'media/1/plan.png');
    expect(detail.media[3].isCover, isFalse);

    expect(
      [for (final group in detail.groups) group.name],
      ['海淀', '预算 5000 以内'],
    );
  });

  test('枚举在数据库里存的是自定义 key，不是中文标签', () async {
    final id = await repository.saveListing(
      ListingDraft(
        name: '合租朝南',
        rentalType: RentalType.shared,
        viewingStatus: ViewingStatus.viewed,
        orientation: Orientation.south,
        media: [
          MediaDraft(
            kind: MediaKind.photo,
            relativePath: 'media/1/a.jpg',
            spaceTags: [SpaceTag.livingRoom, SpaceTag.balcony],
          ),
        ],
      ),
    );

    final listing = await db
        .customSelect(
          'SELECT rental_type, viewing_status, orientation FROM listings WHERE id = ?',
          variables: [Variable.withInt(id)],
        )
        .getSingle();
    expect(listing.read<String>('rental_type'), 'shared');
    expect(listing.read<String>('viewing_status'), 'viewed');
    expect(listing.read<String>('orientation'), 'south');

    final media = await db
        .customSelect(
          'SELECT kind, space_tags FROM media_items WHERE listing_id = ?',
          variables: [Variable.withInt(id)],
        )
        .getSingle();
    expect(media.read<String>('kind'), 'photo');
    expect(media.read<String>('space_tags'), '["livingRoom","balcony"]');
  });

  test('数据库里出现未知的 key 时，读取报错而不是猜一个值', () async {
    final id = await repository.saveListing(ListingDraft(name: '脏数据'));

    await db.customUpdate(
      'UPDATE listings SET rental_type = ? WHERE id = ?',
      variables: [Variable.withString('合租'), Variable.withInt(id)],
    );

    await expectLater(
      repository.getListing(id),
      throwsA(isA<FormatException>()),
    );
  });

  test('再次保存已有房源会整条覆盖，旧字段和旧子清单都不残留', () async {
    final id = await repository.saveListing(
      ListingDraft(
        name: '旧名称',
        monthlyRent: 6000,
        rentalType: RentalType.whole,
        pros: ['旧优点'],
        extraFees: [
          ExtraFeeDraft(name: '旧费用', amount: 100, period: FeePeriod.monthly),
        ],
        media: [
          MediaDraft(kind: MediaKind.photo, relativePath: 'media/old.jpg'),
        ],
      ),
    );
    final keptMediaId = (await repository.getListing(id))!.media.single.id;

    await repository.saveListing(
      ListingDraft(
        id: id,
        name: '新名称',
        pros: ['新优点'],
        media: [
          MediaDraft(
            id: keptMediaId,
            kind: MediaKind.photo,
            relativePath: 'media/new.jpg',
            isCover: true,
          ),
        ],
      ),
    );

    final detail = (await repository.getListing(id))!;
    expect(detail.listing.name, '新名称');
    expect(detail.listing.monthlyRent, isNull);
    expect(detail.listing.rentalType, isNull);
    expect(detail.listing.viewingStatus, ViewingStatus.toView);
    expect([for (final pro in detail.pros) pro.content], ['新优点']);
    expect(detail.extraFees, isEmpty);
    expect(detail.media.single.id, keptMediaId);
    expect(detail.media.single.relativePath, 'media/new.jpg');
    expect(detail.media.single.isCover, isTrue);
  });

  test('删除房源会清掉它的子记录和分组关联，并返回媒体文件路径', () async {
    final groupId = await repository.createGroup('朝阳');
    final otherId = await repository.saveListing(
      ListingDraft(
        name: '别的房源',
        media: [
          MediaDraft(kind: MediaKind.photo, relativePath: 'media/other.jpg'),
        ],
      ),
    );
    final id = await repository.saveListing(
      ListingDraft(
        name: '要删掉的房源',
        pros: ['优点'],
        cons: ['缺点'],
        extraFees: [ExtraFeeDraft(name: '物业费', amount: 180)],
        sources: [ListingSourceDraft(platform: '贝壳')],
        appliances: [ApplianceDraft(name: '空调')],
        media: [
          MediaDraft(kind: MediaKind.photo, relativePath: 'media/a.jpg'),
          MediaDraft(
            kind: MediaKind.video,
            relativePath: 'media/b.mp4',
            thumbnailRelativePath: 'media/b_thumb.jpg',
          ),
        ],
        groupIds: [groupId],
      ),
    );

    final paths = await repository.deleteListing(id);

    expect(paths, ['media/a.jpg', 'media/b.mp4', 'media/b_thumb.jpg']);
    expect(await repository.getListing(id), isNull);
    expect(await db.select(db.listingPros).get(), isEmpty);
    expect(await db.select(db.listingCons).get(), isEmpty);
    expect(await db.select(db.listingExtraFees).get(), isEmpty);
    expect(await db.select(db.listingSources).get(), isEmpty);
    expect(await db.select(db.listingAppliances).get(), isEmpty);
    expect(await db.select(db.listingGroups).get(), isEmpty);
    // 分组、别的房源和它的媒体都不受影响
    expect(await repository.getGroups(), hasLength(1));
    expect(await repository.getListing(otherId), isNotNull);
    final otherMedia = await db.select(db.mediaItems).get();
    expect(otherMedia, hasLength(1));
    expect(otherMedia.single.relativePath, 'media/other.jpg');
  });

  test('名称为空或只有空白时拒绝保存', () async {
    expect(
      () => repository.saveListing(ListingDraft(name: '')),
      throwsArgumentError,
    );
    expect(
      () => repository.saveListing(ListingDraft(name: '   ')),
      throwsArgumentError,
    );
    expect(await db.select(db.listings).get(), isEmpty);
  });

  test('只有照片能当封面，一条房源最多一张封面', () async {
    expect(
      () => repository.saveListing(
        ListingDraft(
          name: '草图当封面',
          media: [
            MediaDraft(
              kind: MediaKind.floorPlan,
              relativePath: 'media/plan.png',
              isCover: true,
            ),
          ],
        ),
      ),
      throwsArgumentError,
    );

    expect(
      () => repository.saveListing(
        ListingDraft(
          name: '两张封面',
          media: [
            MediaDraft(
              kind: MediaKind.photo,
              relativePath: 'media/a.jpg',
              isCover: true,
            ),
            MediaDraft(
              kind: MediaKind.photo,
              relativePath: 'media/b.jpg',
              isCover: true,
            ),
          ],
        ),
      ),
      throwsArgumentError,
    );

    expect(await db.select(db.listings).get(), isEmpty);
  });

  test('分组名唯一，重名被拒绝', () async {
    await repository.createGroup('海淀');

    expect(() => repository.createGroup('海淀'), throwsA(anything));
    expect(await repository.getGroups(), hasLength(1));
  });

  test('保存时记下创建时间和更新时间，再次保存只动更新时间', () async {
    final id = await repository.saveListing(ListingDraft(name: '时间戳'));
    final first = (await repository.getListing(id))!.listing;

    await repository.saveListing(ListingDraft(id: id, name: '改个名'));
    final second = (await repository.getListing(id))!.listing;

    expect(second.createdAt, first.createdAt);
    expect(second.updatedAt.isBefore(first.updatedAt), isFalse);
  });

  test('新建的分组记下创建时间', () async {
    final id = await repository.createGroup('海淀');

    final group = (await repository.getGroups()).single;

    expect(group.id, id);
    expect(group.createdAt, isNotNull);
  });

  test('新建分组时去掉首尾空白，重名时抛 DuplicateGroupNameException', () async {
    await repository.createGroup(' 海淀 ');

    expect((await repository.getGroups()).single.name, '海淀');
    await expectLater(
      repository.createGroup('海淀'),
      throwsA(isA<DuplicateGroupNameException>()),
    );
    expect(await repository.getGroups(), hasLength(1));
  });

  test('分组可以重命名；重名被拒绝且原名不变，改成自己的名字不算重名', () async {
    final haidian = await repository.createGroup('海淀');
    await repository.createGroup('朝阳');

    await repository.renameGroup(haidian, '  海淀区  ');
    expect(
      [for (final group in await repository.getGroups()) group.name],
      ['朝阳', '海淀区'],
    );

    await repository.renameGroup(haidian, '海淀区');

    await expectLater(
      repository.renameGroup(haidian, '朝阳'),
      throwsA(isA<DuplicateGroupNameException>()),
    );
    expect(
      [for (final group in await repository.getGroups()) group.name],
      ['朝阳', '海淀区'],
    );
  });

  test('分组名不能为空或只有空白，重命名也一样', () async {
    await expectLater(repository.createGroup('   '), throwsArgumentError);

    final id = await repository.createGroup('海淀');
    await expectLater(repository.renameGroup(id, '  '), throwsArgumentError);
    expect((await repository.getGroups()).single.name, '海淀');
  });

  test('删除分组只解除归属：房源还在，其他分组的归属不受影响', () async {
    final haidian = await repository.createGroup('海淀');
    final chaoyang = await repository.createGroup('朝阳');
    final first = await repository.saveListing(
      ListingDraft(name: '两套都进', groupIds: [haidian, chaoyang]),
    );
    final second = await repository.saveListing(
      ListingDraft(name: '只进海淀', groupIds: [haidian]),
    );
    final third = await repository.saveListing(ListingDraft(name: '没有分组'));

    await repository.deleteGroup(haidian);

    expect(
      [for (final group in await repository.getGroups()) group.name],
      ['朝阳'],
    );

    final firstDetail = (await repository.getListing(first))!;
    expect(firstDetail.listing.name, '两套都进');
    expect([for (final group in firstDetail.groups) group.name], ['朝阳']);

    final secondDetail = (await repository.getListing(second))!;
    expect(secondDetail.listing.name, '只进海淀');
    expect(secondDetail.groups, isEmpty);

    final thirdDetail = (await repository.getListing(third))!;
    expect(thirdDetail.listing.name, '没有分组');
    expect(thirdDetail.groups, isEmpty);

    expect(await repository.watchListingGroups().first, hasLength(1));
  });

  test('watchListingGroups 给出当前全部房源与分组关联', () async {
    final haidian = await repository.createGroup('海淀');
    final chaoyang = await repository.createGroup('朝阳');
    final first = await repository.saveListing(
      ListingDraft(name: '甲', groupIds: [haidian, chaoyang]),
    );
    final second = await repository.saveListing(
      ListingDraft(name: '乙', groupIds: [chaoyang]),
    );
    await repository.saveListing(ListingDraft(name: '丙'));

    final links = await repository.watchListingGroups().first;

    expect(
      {for (final link in links) (link.listingId, link.groupId)},
      {(first, haidian), (first, chaoyang), (second, chaoyang)},
    );
  });

  test('直接写库时看房状态默认待看、家电数量默认 1', () async {
    final now = DateTime(2026, 3, 14);
    final listingId = await db
        .into(db.listings)
        .insert(
          ListingsCompanion.insert(
            name: '直接写库',
            createdAt: now,
            updatedAt: now,
          ),
        );
    await db
        .into(db.listingAppliances)
        .insert(
          ListingAppliancesCompanion.insert(
            listingId: listingId,
            position: 0,
            name: '空调',
          ),
        );

    final detail = (await repository.getListing(listingId))!;

    expect(detail.listing.viewingStatus, ViewingStatus.toView);
    expect(detail.appliances.single.quantity, 1);
  });

  test('地址只来自定位：没有经纬度时不能有地址，经纬度必须成对', () async {
    expect(
      () => repository.saveListing(
        ListingDraft(name: '手填地址', address: '北京市海淀区中关村大街 1 号'),
      ),
      throwsArgumentError,
    );
    expect(
      () => repository.saveListing(
        ListingDraft(name: '半个坐标', longitude: 116.3168),
      ),
      throwsArgumentError,
    );

    // 定位成功但地址没回填：坐标留下，地址为空。
    final id = await repository.saveListing(
      ListingDraft(name: '未取得地址', longitude: 116.3168, latitude: 39.9839),
    );

    final listing = (await repository.getListing(id))!.listing;
    expect(listing.address, isNull);
    expect(listing.longitude, 116.3168);
    expect(listing.latitude, 39.9839);
  });

  test('等级必须是 1 到 5，综合评分必须是 1 到 10', () async {
    expect(
      () => repository.saveListing(
        ListingDraft(name: '等级越界', noiseNightLevel: 6),
      ),
      throwsArgumentError,
    );
    expect(
      () => repository.saveListing(ListingDraft(name: '等级越界', hygieneLevel: 0)),
      throwsArgumentError,
    );
    expect(
      () =>
          repository.saveListing(ListingDraft(name: '评分越界', overallRating: 11)),
      throwsArgumentError,
    );

    final id = await repository.saveListing(
      ListingDraft(name: '边界值', noiseNightLevel: 5, overallRating: 10),
    );

    final listing = (await repository.getListing(id))!.listing;
    expect(listing.noiseNightLevel, 5);
    expect(listing.overallRating, 10);
  });

  test('家电数量必须是正整数', () async {
    for (final quantity in [0, -1]) {
      expect(
        () => repository.saveListing(
          ListingDraft(
            name: '数量不合法',
            appliances: [ApplianceDraft(name: '空调', quantity: quantity)],
          ),
        ),
        throwsArgumentError,
      );
    }
    expect(await db.select(db.listings).get(), isEmpty);
  });

  test('媒体文件只存相对路径', () async {
    for (final absolute in ['/data/user/0/a.jpg', 'C:\\media\\a.jpg', '  ']) {
      expect(
        () => repository.saveListing(
          ListingDraft(
            name: '绝对路径',
            media: [MediaDraft(kind: MediaKind.photo, relativePath: absolute)],
          ),
        ),
        throwsArgumentError,
      );
    }

    expect(
      () => repository.saveListing(
        ListingDraft(
          name: '缩略图是绝对路径',
          media: [
            MediaDraft(
              kind: MediaKind.video,
              relativePath: 'media/a.mp4',
              thumbnailRelativePath: '/data/user/0/thumb.jpg',
            ),
          ],
        ),
      ),
      throwsArgumentError,
    );

    expect(await db.select(db.mediaItems).get(), isEmpty);
  });

  test('视频不能当封面', () async {
    expect(
      () => repository.saveListing(
        ListingDraft(
          name: '视频当封面',
          media: [
            MediaDraft(
              kind: MediaKind.video,
              relativePath: 'media/tour.mp4',
              isCover: true,
            ),
          ],
        ),
      ),
      throwsArgumentError,
    );
    expect(await db.select(db.listings).get(), isEmpty);
  });

  test('删除一条媒体只清掉它的记录并返回它的文件路径，别的媒体和房源不受影响', () async {
    final otherId = await repository.saveListing(
      ListingDraft(
        name: '别的房源',
        media: [
          MediaDraft(kind: MediaKind.photo, relativePath: 'media/other.jpg'),
        ],
      ),
    );
    final id = await repository.saveListing(
      ListingDraft(
        name: '有媒体的房源',
        media: [
          MediaDraft(
            kind: MediaKind.photo,
            relativePath: 'media/a.jpg',
            isCover: true,
            spaceTags: [SpaceTag.livingRoom],
          ),
          MediaDraft(
            kind: MediaKind.video,
            relativePath: 'media/b.mp4',
            thumbnailRelativePath: 'media/b_thumb.jpg',
          ),
        ],
      ),
    );
    final detail = (await repository.getListing(id))!;
    final photo = detail.media.firstWhere((m) => m.kind == MediaKind.photo);
    final video = detail.media.firstWhere((m) => m.kind == MediaKind.video);
    final updatedBefore = detail.listing.updatedAt;

    final photoPaths = await repository.deleteMediaItem(id, photo.id);

    expect(photoPaths, ['media/a.jpg']);
    final afterPhoto = (await repository.getListing(id))!;
    expect(afterPhoto.media.map((m) => m.id), [video.id]);
    expect(afterPhoto.media.single.isCover, isFalse);
    expect(afterPhoto.listing.updatedAt.isBefore(updatedBefore), isFalse);

    final videoPaths = await repository.deleteMediaItem(id, video.id);

    expect(videoPaths, ['media/b.mp4', 'media/b_thumb.jpg']);
    expect((await repository.getListing(id))!.media, isEmpty);
    expect(
      (await repository.getListing(otherId))!.media.single.relativePath,
      'media/other.jpg',
    );
  });

  test('删除不属于这条房源或不存在的媒体时什么都不做', () async {
    final id = await repository.saveListing(
      ListingDraft(
        name: '有媒体的房源',
        media: [MediaDraft(kind: MediaKind.photo, relativePath: 'media/a.jpg')],
      ),
    );
    final otherId = await repository.saveListing(
      ListingDraft(
        name: '别的房源',
        media: [
          MediaDraft(kind: MediaKind.photo, relativePath: 'media/other.jpg'),
        ],
      ),
    );
    final otherMedia = (await repository.getListing(otherId))!.media.single;

    expect(await repository.deleteMediaItem(id, otherMedia.id), isEmpty);
    expect(await repository.deleteMediaItem(id, 999999), isEmpty);
    expect((await repository.getListing(id))!.media, hasLength(1));
    expect((await repository.getListing(otherId))!.media, hasLength(1));
  });
}
