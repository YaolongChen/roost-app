import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' show Icons, MaterialApp;
import 'package:roost/data/database/app_database.dart';
import 'package:roost/data/repositories/listing_repository.dart';
import 'package:roost/domain/listing_enums.dart';
import 'package:roost/domain/listing_fields.dart';
import 'package:roost/i18n/strings.g.dart';
import 'package:roost/providers.dart';
import 'package:roost/ui/comparison_page.dart';
import 'package:roost/ui/listing_field_labels.dart';

import '../support/roost_app_harness.dart';

Future<void> tapCompareToggle(
  WidgetTester tester,
  String name, {
  bool selected = false,
}) async {
  final label = selected ? '将「$name」移出对比' : '将「$name」加入对比';
  final finder = find.byTooltip(label);
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

Future<void> openCompare(WidgetTester tester) async {
  await tester.tap(find.textContaining('对比 ('));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('少于 2 套时点「对比」提示至少选 2 套', (tester) async {
    useTallView(tester);
    final app = await pumpRoostApp(tester);
    final repository = ListingRepository(app.database);
    await saveListingForTest(tester, repository, ListingDraft(name: '甲'));
    await saveListingForTest(tester, repository, ListingDraft(name: '乙'));
    await tester.pumpAndSettle();

    expect(find.textContaining('对比 ('), findsNothing);
    await tapCompareToggle(tester, '乙');
    expect(find.text('对比 (1)'), findsOneWidget);

    await tester.tap(find.text('对比 (1)'));
    await tester.pumpAndSettle();
    expect(find.text('至少选 2 套'), findsOneWidget);
    expect(find.text('只看差异'), findsNothing);

    // 再勾选一套变成 2，取消又回到 1。
    await tapCompareToggle(tester, '甲');
    expect(find.text('对比 (2)'), findsOneWidget);
    await tapCompareToggle(tester, '甲', selected: true);
    expect(find.text('对比 (1)'), findsOneWidget);
  });

  testWidgets('对比篮上限 4 套，超过时不能加并给出可见反馈', (tester) async {
    useTallView(tester);
    final app = await pumpRoostApp(tester);
    final repository = ListingRepository(app.database);
    for (final name in ['甲', '乙', '丙', '丁', '戊']) {
      await saveListingForTest(tester, repository, ListingDraft(name: name));
    }
    await tester.pumpAndSettle();

    for (final name in ['甲', '乙', '丙', '丁']) {
      await tapCompareToggle(tester, name);
    }
    expect(find.text('对比 (4)'), findsOneWidget);

    await tapCompareToggle(tester, '戊');
    expect(find.text('最多只能对比 4 套房源'), findsOneWidget);
    expect(find.text('对比 (4)'), findsOneWidget);
    expect(find.text('对比 (5)'), findsNothing);
    expect(find.byTooltip('将「戊」加入对比'), findsOneWidget);
    expect(find.byTooltip('将「戊」移出对比'), findsNothing);

    // 移出一套后就能再加入。
    await tapCompareToggle(tester, '甲', selected: true);
    expect(find.text('对比 (3)'), findsOneWidget);
    await tapCompareToggle(tester, '戊');
    expect(find.text('对比 (4)'), findsOneWidget);
    expect(find.byTooltip('将「戊」移出对比'), findsOneWidget);
  });

  testWidgets('删除房源后对比篮剔除失效 id，不显示幽灵列', (tester) async {
    useTallView(tester);
    final app = await pumpRoostApp(tester);
    final repository = ListingRepository(app.database);
    await saveListingForTest(tester, repository, ListingDraft(name: '甲'));
    final idB = await saveListingForTest(
      tester,
      repository,
      ListingDraft(name: '乙'),
    );
    await saveListingForTest(tester, repository, ListingDraft(name: '丙'));
    await tester.pumpAndSettle();

    await tapCompareToggle(tester, '甲');
    await tapCompareToggle(tester, '乙');
    await tapCompareToggle(tester, '丙');
    expect(find.text('对比 (3)'), findsOneWidget);

    // 从界面删除甲：对比篮里的 id 也跟着移除。列表按最近更新排序，甲在最下面。
    await tester.tap(find.byTooltip('删除').last);
    await tester.pumpAndSettle();
    expect(find.text('删除房源'), findsOneWidget);
    await tester.tap(find.text('删除'));
    await pumpUntil(tester, () => find.text('甲').evaluate().isEmpty);
    expect(find.text('对比 (2)'), findsOneWidget);
    expect(find.text('对比 (3)'), findsNothing);

    // 绕过界面直接删库里的乙：有效对比篮也会剔除它。
    await runDbWriteForTest(tester, () => repository.deleteListing(idB));
    await tester.pumpAndSettle();
    expect(find.text('对比 (1)'), findsOneWidget);
    expect(find.text('对比 (2)'), findsNothing);

    // 只剩 1 套，点对比只提示，不崩也不打开幽灵列。
    await tester.tap(find.text('对比 (1)'));
    await tester.pumpAndSettle();
    expect(find.text('至少选 2 套'), findsOneWidget);
    expect(find.text('只看差异'), findsNothing);
  });

  testWidgets('对比表按五个分区列出全部字段，未填显示未填，地址没有显示未定位', (tester) async {
    useTallView(tester);
    final app = await pumpRoostApp(tester);
    final repository = ListingRepository(app.database);
    await saveListingForTest(tester, repository, ListingDraft(name: '甲'));
    await saveListingForTest(tester, repository, ListingDraft(name: '乙'));
    await tester.pumpAndSettle();

    await tapCompareToggle(tester, '甲');
    await tapCompareToggle(tester, '乙');
    await openCompare(tester);

    expect(find.text('对比'), findsOneWidget);
    expect(find.text('只看差异'), findsOneWidget);
    expect(find.text('隐藏全空'), findsOneWidget);

    for (final section in ListingSection.values) {
      expect(
        find.text(listingSectionLabel(section)),
        findsOneWidget,
        reason: '缺少分区 $section',
      );
    }
    for (final field in listingFields) {
      expect(
        find.text(listingFieldLabel(field.key)),
        findsOneWidget,
        reason: '缺少字段 ${field.key}',
      );
    }
    for (final key in [
      'sources',
      'extraFees',
      'appliances',
      'pros',
      'cons',
      'media',
    ]) {
      expect(
        find.text(listingFieldLabel(key)),
        findsOneWidget,
        reason: '缺少列表字段 $key',
      );
    }
    expect(find.text('月均总成本'), findsOneWidget);
    expect(find.text('首月总支出'), findsOneWidget);

    // 两套都没定位：地址显示「未定位」，其余未填字段显示「未填」。
    expect(find.text('未定位'), findsNWidgets(2));
    expect(find.text('未填'), findsWidgets);
    expect(find.text('待看'), findsNWidgets(2));
    // 两套都缺月租：派生指标显示与详情页一致文案。
    expect(find.text('无法计算（缺月租）'), findsNWidgets(2));
    expect(find.text('无法计算（缺月租、押金月数、付款周期月数）'), findsNWidgets(2));
  });

  testWidgets('界面缝：两套房源填不同字段，对比表显示差异行，两个开关按规则过滤', (tester) async {
    useTallView(tester);
    final app = await pumpRoostApp(tester);
    final repository = ListingRepository(app.database);
    await saveListingForTest(
      tester,
      repository,
      ListingDraft(
        name: '阳光里两居',
        address: '北京市海淀区中关村大街 1 号',
        longitude: 116.3168,
        latitude: 39.9839,
        nearestDoorDistanceMeters: 20,
        fullAddressText: '北京市海淀区中关村大街1号',
        rentalType: RentalType.whole,
        landlordType: LandlordType.individual,
        viewingStatus: ViewingStatus.considering,
        monthlyRent: 5200,
        depositMonths: 2,
        paymentCycleMonths: 3,
        waterMonthlyEstimate: 60,
        electricityMonthlyEstimate: 180,
        agencyFeeType: AgencyFeeType.ratio,
        agencyFeeValue: 0.5,
        buildingArea: 68.5,
        layoutRooms: 2,
        layoutHalls: 1,
        layoutBathrooms: 1,
        floor: 6,
        totalFloors: 18,
        hasElevator: true,
        orientation: Orientation.south,
        sources: [ListingSourceDraft(platform: '贝壳', linkOrNote: '链接A')],
        appliances: [
          ApplianceDraft(name: '空调', quantity: 2),
          ApplianceDraft(name: '冰箱'),
        ],
        pros: ['采光好'],
        cons: ['临街'],
        extraFees: [
          ExtraFeeDraft(name: '物业费', amount: 180, period: FeePeriod.monthly),
          ExtraFeeDraft(name: '宽带初装', amount: 300, period: FeePeriod.oneTime),
        ],
        media: [
          MediaDraft(kind: MediaKind.photo, relativePath: 'media/a1.jpg'),
          MediaDraft(kind: MediaKind.photo, relativePath: 'media/a2.jpg'),
        ],
        overallRating: 8,
      ),
    );
    await saveListingForTest(
      tester,
      repository,
      ListingDraft(
        name: '朝阳一居',
        rentalType: RentalType.shared,
        monthlyRent: 4800,
        depositMonths: 1,
        paymentCycleMonths: 3,
        buildingArea: 68.5,
        sources: [ListingSourceDraft(linkOrNote: '备注B')],
        appliances: [ApplianceDraft(name: '空调', quantity: 1)],
        pros: ['交通方便'],
        extraFees: [
          ExtraFeeDraft(name: '物业费', amount: 200, period: FeePeriod.monthly),
        ],
        media: [
          MediaDraft(kind: MediaKind.photo, relativePath: 'media/b1.jpg'),
        ],
      ),
    );
    await tester.pumpAndSettle();

    await tapCompareToggle(tester, '阳光里两居');
    await tapCompareToggle(tester, '朝阳一居');
    await openCompare(tester);

    // 默认两个开关都关：显示全部行，包括相同行和全空行。
    expect(find.text('建筑面积'), findsOneWidget);
    expect(find.text('68.5 平方米'), findsNWidgets(2));
    expect(find.text('采光夜间等级'), findsOneWidget);
    expect(find.text('月租'), findsOneWidget);
    expect(find.text('5200 元'), findsOneWidget);
    expect(find.text('4800 元'), findsOneWidget);
    expect(find.text('北京市海淀区中关村大街 1 号'), findsOneWidget);
    expect(find.text('未定位'), findsOneWidget);
    expect(find.text('有 2 张照片'), findsOneWidget);
    expect(find.text('有 1 张照片'), findsOneWidget);
    expect(find.text('贝壳'), findsOneWidget);
    expect(find.text('链接A'), findsOneWidget);
    expect(find.text('备注B'), findsOneWidget);
    expect(find.text('空调 ×2'), findsOneWidget);
    expect(find.text('空调 ×1'), findsOneWidget);
    expect(find.text('冰箱 ×1'), findsOneWidget);
    expect(find.text('采光好'), findsOneWidget);
    expect(find.text('交通方便'), findsOneWidget);
    expect(find.text('临街'), findsOneWidget);
    expect(find.text('宽带初装'), findsOneWidget);
    expect(find.text('8 分'), findsOneWidget);
    // 派生指标两行：完整费用的 5620 / 29080，缺水电的 5000（未含水电）/ 19400。
    expect(find.text('月均总成本'), findsOneWidget);
    expect(find.text('首月总支出'), findsOneWidget);
    expect(find.text('5620 元'), findsOneWidget);
    expect(find.text('29080 元'), findsOneWidget);
    expect(find.text('5000 元（未含水电）'), findsOneWidget);
    expect(find.text('19400 元'), findsOneWidget);

    // 只看差异：相同行和全空行隐藏，一方未填的行保留。
    await tester.tap(find.text('只看差异'));
    await tester.pumpAndSettle();
    expect(find.text('建筑面积'), findsNothing);
    expect(find.text('68.5 平方米'), findsNothing);
    expect(find.text('付款周期月数'), findsNothing);
    expect(find.text('采光夜间等级'), findsNothing);
    expect(find.text('月租'), findsOneWidget);
    expect(find.text('5200 元'), findsOneWidget);
    expect(find.text('4800 元'), findsOneWidget);
    expect(find.text('综合评分'), findsOneWidget);
    expect(find.text('8 分'), findsOneWidget);
    expect(find.text('地址'), findsOneWidget);
    expect(find.text('未定位'), findsOneWidget);

    // 只开隐藏全空：相同但已填的行回来，全空行隐藏。
    await tester.tap(find.text('只看差异'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('隐藏全空'));
    await tester.pumpAndSettle();
    expect(find.text('建筑面积'), findsOneWidget);
    expect(find.text('68.5 平方米'), findsNWidgets(2));
    expect(find.text('采光夜间等级'), findsNothing);
    expect(find.text('综合评分'), findsOneWidget);
    expect(find.text('8 分'), findsOneWidget);
    expect(find.text('月租'), findsOneWidget);

    // 两个同时打开：全空行仍然隐藏，相同且非空的行隐藏，有差异的行保留。
    await tester.tap(find.text('只看差异'));
    await tester.pumpAndSettle();
    expect(find.text('建筑面积'), findsNothing);
    expect(find.text('采光夜间等级'), findsNothing);
    expect(find.text('综合评分'), findsOneWidget);
    expect(find.text('8 分'), findsOneWidget);
    expect(find.text('月租'), findsOneWidget);
    expect(find.text('5200 元'), findsOneWidget);
    expect(find.text('4800 元'), findsOneWidget);
  });

  testWidgets('对比表的月均总成本和首月总支出与详情页算法、缺项文案一致', (tester) async {
    useTallView(tester);
    final app = await pumpRoostApp(tester);
    final repository = ListingRepository(app.database);
    await saveListingForTest(
      tester,
      repository,
      ListingDraft(
        name: '完整费用',
        monthlyRent: 5200,
        depositMonths: 2,
        paymentCycleMonths: 3,
        waterMonthlyEstimate: 60,
        electricityMonthlyEstimate: 180,
        agencyFeeType: AgencyFeeType.ratio,
        agencyFeeValue: 0.5,
        extraFees: [
          ExtraFeeDraft(name: '物业费', amount: 180, period: FeePeriod.monthly),
          ExtraFeeDraft(name: '网费', amount: 300, period: FeePeriod.quarterly),
          ExtraFeeDraft(name: '取暖费', amount: 2400, period: FeePeriod.yearly),
          ExtraFeeDraft(name: '宽带初装', amount: 300, period: FeePeriod.oneTime),
        ],
      ),
    );
    await saveListingForTest(
      tester,
      repository,
      ListingDraft(
        name: '固定费用不全',
        monthlyRent: 3000,
        depositMonths: 1,
        paymentCycleMonths: 3,
        extraFees: [ExtraFeeDraft(name: '物业费', period: FeePeriod.monthly)],
      ),
    );
    await saveListingForTest(
      tester,
      repository,
      ListingDraft(
        name: '未含水电',
        monthlyRent: 3000,
        depositMonths: 1,
        paymentCycleMonths: 3,
        waterMonthlyEstimate: 60,
      ),
    );
    await tester.pumpAndSettle();

    // 详情页上的文案作为基准。
    await tester.tap(find.text('完整费用'));
    await tester.pumpAndSettle();
    expect(find.text('月均总成本'), findsOneWidget);
    expect(find.text('首月总支出'), findsOneWidget);
    expect(find.text('5920 元'), findsOneWidget);
    expect(find.text('31780 元'), findsOneWidget);
    await tester.tap(find.byTooltip('返回'));
    await tester.pumpAndSettle();

    await tapCompareToggle(tester, '完整费用');
    await tapCompareToggle(tester, '固定费用不全');
    await tapCompareToggle(tester, '未含水电');
    await openCompare(tester);

    expect(find.text('月均总成本'), findsOneWidget);
    expect(find.text('首月总支出'), findsOneWidget);
    expect(find.text('5920 元'), findsOneWidget);
    expect(find.text('31780 元'), findsOneWidget);
    expect(find.text('无法计算（缺「物业费」的金额）'), findsNWidgets(2));
    expect(find.text('3000 元（未含水电）'), findsOneWidget);
    expect(find.text('12000 元'), findsOneWidget);
  });

  testWidgets('照片不显示图，只显示张数', (tester) async {
    useTallView(tester);
    final app = await pumpRoostApp(tester);
    final repository = ListingRepository(app.database);
    await saveListingForTest(
      tester,
      repository,
      ListingDraft(
        name: '有照片',
        media: [
          MediaDraft(kind: MediaKind.photo, relativePath: 'media/1.jpg'),
          MediaDraft(kind: MediaKind.photo, relativePath: 'media/2.jpg'),
        ],
      ),
    );
    await saveListingForTest(
      tester,
      repository,
      ListingDraft(
        name: '多类媒体',
        media: [
          MediaDraft(kind: MediaKind.photo, relativePath: 'media/3.jpg'),
          MediaDraft(kind: MediaKind.video, relativePath: 'media/4.mp4'),
          MediaDraft(kind: MediaKind.floorPlan, relativePath: 'media/5.png'),
        ],
      ),
    );
    await tester.pumpAndSettle();

    await tapCompareToggle(tester, '有照片');
    await tapCompareToggle(tester, '多类媒体');
    await openCompare(tester);

    expect(find.text('照片与视频'), findsOneWidget);
    expect(find.text('有 2 张照片'), findsOneWidget);
    expect(find.text('有 1 张照片'), findsOneWidget);
    expect(find.text('有 1 段视频'), findsOneWidget);
    expect(find.text('有 1 张户型草图'), findsOneWidget);
    expect(find.byIcon(Icons.image_outlined), findsNothing);
  });

  testWidgets('对比页内少于 2 套时显示至少选 2 套', (tester) async {
    final database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);
    final repository = ListingRepository(database);
    final id = await tester.runAsync(
      () => repository.saveListing(ListingDraft(name: '唯一')),
    );
    await pumpComparisonPage(tester, database: database, listingIds: [id!]);

    expect(find.text('至少选 2 套'), findsOneWidget);
    expect(find.text('只看差异'), findsNothing);
  });

  testWidgets('对比页加载失败时显示加载失败', (tester) async {
    final database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);
    await pumpComparisonPage(
      tester,
      database: database,
      listingIds: const [1, 2],
      repository: _FailingListingRepository(database),
    );

    expect(find.text('加载失败'), findsOneWidget);
    expect(find.text('只看差异'), findsNothing);
  });
}

Future<void> pumpComparisonPage(
  WidgetTester tester, {
  required AppDatabase database,
  required List<int> listingIds,
  ListingRepository? repository,
}) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        appDatabaseProvider.overrideWithValue(database),
        if (repository != null)
          listingRepositoryProvider.overrideWithValue(repository),
      ],
      child: TranslationProvider(
        child: MaterialApp(home: ComparisonPage(listingIds: listingIds)),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

class _FailingListingRepository extends ListingRepository {
  _FailingListingRepository(super.db);

  @override
  Future<ListingDetail?> getListing(int id) async {
    throw StateError('加载失败');
  }
}
