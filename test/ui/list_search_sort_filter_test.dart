import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
import 'package:roost/data/repositories/listing_repository.dart';
import 'package:roost/domain/listing_enums.dart';

import '../support/form_helpers.dart';
import '../support/media_fixtures.dart';
import '../support/roost_app_harness.dart';

/// 列表里各条房源按 [names] 的顺序从上到下排列。
void expectOrder(WidgetTester tester, List<String> names) {
  final tops = [
    for (final name in names) tester.getTopLeft(find.text(name)).dy,
  ];
  for (var i = 1; i < tops.length; i++) {
    expect(
      tops[i],
      greaterThan(tops[i - 1]),
      reason: '「${names[i]}」应排在「${names[i - 1]}」下面',
    );
  }
}

void main() {
  testWidgets('界面缝：按名称和地址搜索房源', (tester) async {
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
      ),
    );
    await saveListingForTest(
      tester,
      repository,
      ListingDraft(
        name: '朝阳一居',
        address: '北京市朝阳区建国路 2 号',
        longitude: 116.4605,
        latitude: 39.9087,
      ),
    );
    await saveListingForTest(tester, repository, ListingDraft(name: '还没定位的房源'));
    await tester.pumpAndSettle();

    // 地址里的词能搜到，搜不到的不出现。
    await enterField(tester, '搜索名称或地址', '中关村');
    await tester.pumpAndSettle();
    expect(find.text('阳光里两居'), findsOneWidget);
    expect(find.text('朝阳一居'), findsNothing);
    expect(find.text('还没定位的房源'), findsNothing);

    // 名称里的词也能搜到。
    await enterField(tester, '搜索名称或地址', '朝阳');
    await tester.pumpAndSettle();
    expect(find.text('朝阳一居'), findsOneWidget);
    expect(find.text('阳光里两居'), findsNothing);

    await enterField(tester, '搜索名称或地址', '不存在');
    await tester.pumpAndSettle();
    expect(find.text('没有符合条件的房源'), findsOneWidget);

    // 清空搜索词后恢复全部。
    await enterField(tester, '搜索名称或地址', '');
    await tester.pumpAndSettle();
    expect(find.text('阳光里两居'), findsOneWidget);
    expect(find.text('朝阳一居'), findsOneWidget);
    expect(find.text('还没定位的房源'), findsOneWidget);
  });

  testWidgets('界面缝：切换排序和方向，空值排在最后', (tester) async {
    useTallView(tester);
    final app = await pumpRoostApp(tester);
    final repository = ListingRepository(app.database);
    await saveListingForTest(
      tester,
      repository,
      ListingDraft(
        name: '甲',
        monthlyRent: 3000,
        overallRating: 9,
        buildingArea: 80,
        viewingDate: DateTime(2026, 3, 1),
      ),
    );
    await saveListingForTest(
      tester,
      repository,
      ListingDraft(
        name: '乙',
        monthlyRent: 5000,
        overallRating: 7,
        buildingArea: 60,
        viewingDate: DateTime(2026, 3, 10),
      ),
    );
    await saveListingForTest(tester, repository, ListingDraft(name: '丙（都没填）'));
    await tester.pumpAndSettle();

    // 默认最近更新：最后保存的排在最前。
    expectOrder(tester, ['丙（都没填）', '乙', '甲']);

    await selectOption(tester, '排序', '月租');
    expectOrder(tester, ['乙', '甲', '丙（都没填）']);

    // 方向按钮把当前排序从高到低换成从低到高，空值仍然排在最后。
    await tester.tap(find.byTooltip('切换为从低到高'));
    await tester.pumpAndSettle();
    expect(find.byTooltip('切换为从高到低'), findsOneWidget);
    expectOrder(tester, ['甲', '乙', '丙（都没填）']);

    // 换排序字段时方向回到默认的从高到低。
    await selectOption(tester, '排序', '综合评分');
    expect(find.byTooltip('切换为从低到高'), findsOneWidget);
    expectOrder(tester, ['甲', '乙', '丙（都没填）']);

    await selectOption(tester, '排序', '建筑面积');
    expectOrder(tester, ['甲', '乙', '丙（都没填）']);

    await selectOption(tester, '排序', '看房日期');
    expect(find.byTooltip('切换为从远到近'), findsOneWidget);
    expectOrder(tester, ['乙', '甲', '丙（都没填）']);

    await selectOption(tester, '排序', '最近更新');
    expectOrder(tester, ['丙（都没填）', '乙', '甲']);
  });

  testWidgets('界面缝：按看房状态、月租区间和分组筛选，清空筛选后恢复', (tester) async {
    useTallView(tester);
    final app = await pumpRoostApp(tester);
    final repository = ListingRepository(app.database);
    final haidian = await createGroupForTest(tester, repository, '海淀');
    final chaoyang = await createGroupForTest(tester, repository, '朝阳');
    await saveListingForTest(
      tester,
      repository,
      ListingDraft(
        name: '甲',
        viewingStatus: ViewingStatus.viewed,
        monthlyRent: 3000,
        groupIds: [haidian],
      ),
    );
    await saveListingForTest(
      tester,
      repository,
      ListingDraft(
        name: '乙',
        viewingStatus: ViewingStatus.considering,
        monthlyRent: 5000,
        groupIds: [chaoyang],
      ),
    );
    await saveListingForTest(
      tester,
      repository,
      ListingDraft(
        name: '丙',
        viewingStatus: ViewingStatus.considering,
        monthlyRent: 8000,
      ),
    );
    await saveListingForTest(
      tester,
      repository,
      ListingDraft(
        name: '丁',
        viewingStatus: ViewingStatus.rejected,
        monthlyRent: 4000,
        groupIds: [haidian],
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('甲'), findsOneWidget);
    expect(find.text('乙'), findsOneWidget);
    expect(find.text('丙'), findsOneWidget);
    expect(find.text('丁'), findsOneWidget);

    // 三种筛选默认收起，先展开筛选面板。
    await tester.tap(find.text('筛选'));
    await tester.pumpAndSettle();

    // 看房状态多选：已看，再加考虑中，是并集。
    await tester.tap(find.widgetWithText(FilterChip, '已看'));
    await tester.pumpAndSettle();
    expect(find.text('甲'), findsOneWidget);
    expect(find.text('丁'), findsNothing);

    await tester.tap(find.widgetWithText(FilterChip, '考虑中'));
    await tester.pumpAndSettle();
    expect(find.text('甲'), findsOneWidget);
    expect(find.text('乙'), findsOneWidget);
    expect(find.text('丙'), findsOneWidget);
    expect(find.text('丁'), findsNothing);

    // 月租区间：4000 到 5000，只剩乙。
    await enterField(tester, '最低月租', '4000');
    await enterField(tester, '最高月租', '5000');
    await tester.pumpAndSettle();
    expect(find.text('乙'), findsOneWidget);
    expect(find.text('甲'), findsNothing);
    expect(find.text('丙'), findsNothing);

    // 再按分组筛：乙在朝阳，海淀里没有符合条件的。
    await tester.tap(find.widgetWithText(FilterChip, '海淀'));
    await tester.pumpAndSettle();
    expect(find.text('没有符合条件的房源'), findsOneWidget);

    // 清空筛选后恢复全部。
    await tester.tap(find.text('清空筛选'));
    await tester.pumpAndSettle();
    expect(find.text('甲'), findsOneWidget);
    expect(find.text('乙'), findsOneWidget);
    expect(find.text('丙'), findsOneWidget);
    expect(find.text('丁'), findsOneWidget);
  });

  testWidgets('界面缝：卡片显示封面、地址和各项摘要，地址为空时显示「未定位」', (tester) async {
    useTallView(tester);
    final app = await pumpRoostApp(tester);
    final repository = ListingRepository(app.database);
    final haidian = await createGroupForTest(tester, repository, '海淀');
    // 封面文件真实写进沙盒：卡片读得到字节，显示照片本身而不是占位图标。
    File(p.join(app.mediaDirectory.path, 'media', 'cover.png'))
      ..createSync(recursive: true)
      ..writeAsBytesSync(photoPngBytes);
    await saveListingForTest(
      tester,
      repository,
      ListingDraft(
        name: '阳光里两居',
        address: '北京市海淀区中关村大街 1 号',
        longitude: 116.3168,
        latitude: 39.9839,
        monthlyRent: 5200,
        layoutRooms: 2,
        layoutHalls: 1,
        layoutBathrooms: 1,
        buildingArea: 68.5,
        overallRating: 8,
        viewingStatus: ViewingStatus.considering,
        groupIds: [haidian],
        media: [
          MediaDraft(
            kind: MediaKind.photo,
            relativePath: 'media/cover.png',
            isCover: true,
          ),
        ],
      ),
    );
    await saveListingForTest(tester, repository, ListingDraft(name: '还没定位的房源'));
    // 有坐标但地址只有空白：按「地址为空」处理。
    await saveListingForTest(
      tester,
      repository,
      ListingDraft(
        name: '地址是空白串的房源',
        address: '   ',
        longitude: 116.3,
        latitude: 39.9,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('阳光里两居'), findsOneWidget);
    expect(find.text('月租 5200 元'), findsOneWidget);
    expect(find.text('户型 2室1厅1卫'), findsOneWidget);
    expect(find.text('建筑面积 68.5 平方米'), findsOneWidget);
    expect(find.text('综合评分 8 分'), findsOneWidget);
    expect(find.text('所属分组 海淀'), findsOneWidget);
    expect(find.widgetWithText(Chip, '考虑中'), findsOneWidget);
    expect(find.text('北京市海淀区中关村大街 1 号'), findsOneWidget);
    expect(find.bySemanticsLabel('阳光里两居的封面'), findsOneWidget);
    // 有封面的卡片读到了字节、不再显示占位图标；占位图标只出现在另外两张没有封面的卡片上。
    expect(find.byIcon(Icons.image_outlined), findsNWidgets(2));

    // 没有地址的房源和地址只有空白的房源都显示「未定位」，没有封面就不显示封面。
    expect(find.text('未定位'), findsNWidgets(2));
    expect(find.bySemanticsLabel('还没定位的房源的封面'), findsNothing);
    expect(find.text('所属分组 未分组'), findsNWidgets(2));
  });
}
