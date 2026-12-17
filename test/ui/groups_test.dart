import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:roost/data/repositories/listing_repository.dart';

import '../support/roost_app_harness.dart';

/// 分组相关的用例里列表、筛选栏和多个房源同屏，给一个更高的测试视口。
void useTallView(WidgetTester tester) {
  tester.view.physicalSize = const Size(800, 1600);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

Future<void> createGroupInUi(WidgetTester tester, String name) async {
  await tester.tap(find.text('新建分组'));
  await tester.pumpAndSettle();
  await tester.enterText(find.widgetWithText(TextField, '分组名称'), name);
  await tester.tap(find.text('创建'));
  await tester.pumpAndSettle();
}

/// 预置一个分组。和 [saveListingForTest] 一样，每次写库单独包一层 runAsync。
Future<int> createGroupForTest(
  WidgetTester tester,
  ListingRepository repository,
  String name,
) async {
  final id = (await tester.runAsync(() => repository.createGroup(name)))!;
  await tester.pump();
  return id;
}

void main() {
  testWidgets('界面缝：建分组、给房源设两个分组、按其中一个筛选', (tester) async {
    useTallView(tester);
    final app = await pumpRoostApp(tester);
    final repository = ListingRepository(app.database);
    await saveListingForTest(tester, repository, ListingDraft(name: '阳光里两居'));
    await saveListingForTest(tester, repository, ListingDraft(name: '朝阳一居'));

    // 在分组列表里新建两个分组。
    await tester.tap(find.text('分组列表'));
    await tester.pumpAndSettle();
    await createGroupInUi(tester, '海淀');
    await createGroupInUi(tester, '预算 5000 以内');
    expect(find.widgetWithText(ListTile, '海淀'), findsOneWidget);
    expect(find.widgetWithText(ListTile, '预算 5000 以内'), findsOneWidget);

    // 打开「阳光里两居」的编辑表单，把这套房子同时放进两个分组。
    await tester.tap(find.text('房源列表'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('阳光里两居'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('编辑'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilterChip, '海淀'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilterChip, '预算 5000 以内'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('保存'));
    await tester.pumpAndSettle();

    // 详情页只读展示两个分组。
    expect(find.text('房源详情'), findsOneWidget);
    expect(find.text('所属分组'), findsOneWidget);
    expect(find.text('海淀、预算 5000 以内'), findsOneWidget);

    // 回到列表：卡片显示所属分组，另一套没有分组。
    await tester.tap(find.byTooltip('返回'));
    await tester.pumpAndSettle();
    expect(find.text('所属分组 海淀、预算 5000 以内'), findsOneWidget);
    expect(find.text('所属分组 未分组'), findsOneWidget);

    // 按其中一个分组筛选：只剩属于它的那套。
    await tester.tap(find.widgetWithText(FilterChip, '海淀'));
    await tester.pumpAndSettle();
    expect(find.text('阳光里两居'), findsOneWidget);
    expect(find.text('朝阳一居'), findsNothing);

    // 取消「海淀」后恢复全部；再按「未分组」只看到没有分组的那套。
    await tester.tap(find.widgetWithText(FilterChip, '海淀'));
    await tester.pumpAndSettle();
    expect(find.text('阳光里两居'), findsOneWidget);
    expect(find.text('朝阳一居'), findsOneWidget);

    await tester.tap(find.widgetWithText(FilterChip, '未分组'));
    await tester.pumpAndSettle();
    expect(find.text('阳光里两居'), findsNothing);
    expect(find.text('朝阳一居'), findsOneWidget);
  });

  testWidgets('编辑房源时已选分组回填，可以改选或一个都不选', (tester) async {
    useTallView(tester);
    final app = await pumpRoostApp(tester);
    final repository = ListingRepository(app.database);
    final haidian = await createGroupForTest(tester, repository, '海淀');
    final chaoyang = await createGroupForTest(tester, repository, '朝阳');
    final listing = await saveListingForTest(
      tester,
      repository,
      ListingDraft(name: '阳光里两居', groupIds: [haidian, chaoyang]),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('阳光里两居'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('编辑'));
    await tester.pumpAndSettle();

    FilterChip chip(String name) =>
        tester.widget<FilterChip>(find.widgetWithText(FilterChip, name));
    expect(chip('海淀').selected, isTrue);
    expect(chip('朝阳').selected, isTrue);

    // 只留下一个分组。
    await tester.tap(find.widgetWithText(FilterChip, '海淀'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('保存'));
    await tester.pumpAndSettle();
    expect(find.text('朝阳'), findsOneWidget);
    expect(find.text('海淀'), findsNothing);

    // 再次编辑，把剩下的分组也取消。
    await tester.tap(find.text('编辑'));
    await tester.pumpAndSettle();
    expect(chip('朝阳').selected, isTrue);
    await tester.tap(find.widgetWithText(FilterChip, '朝阳'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('保存'));
    await tester.pumpAndSettle();
    expect(find.text('所属分组'), findsOneWidget);
    expect(find.text('未分组'), findsOneWidget);

    final detail = (await tester.runAsync(
      () => repository.getListing(listing),
    ))!;
    expect(detail.groups, isEmpty);
  });

  testWidgets('分组列表能新建分组；空名称和重名都被拒绝并提示', (tester) async {
    useTallView(tester);
    await pumpRoostApp(tester);
    await tester.tap(find.text('分组列表'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('新建分组'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('创建'));
    await tester.pumpAndSettle();
    expect(find.text('请填写分组名称'), findsOneWidget);
    expect(find.widgetWithText(ListTile, '海淀'), findsNothing);

    await tester.enterText(find.widgetWithText(TextField, '分组名称'), '海淀');
    await tester.tap(find.text('创建'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(TextField, '分组名称'), findsNothing);
    expect(find.widgetWithText(ListTile, '海淀'), findsOneWidget);

    // 只有首尾空白不同也算重名；提示后弹窗留着，可以改个名字再提交。
    await tester.tap(find.text('新建分组'));
    await tester.pumpAndSettle();
    await tester.enterText(find.widgetWithText(TextField, '分组名称'), '  海淀  ');
    await tester.tap(find.text('创建'));
    await tester.pumpAndSettle();
    expect(find.text('分组名称已存在'), findsOneWidget);
    expect(find.widgetWithText(TextField, '分组名称'), findsOneWidget);

    await tester.enterText(find.widgetWithText(TextField, '分组名称'), '朝阳');
    await tester.tap(find.text('创建'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(TextField, '分组名称'), findsNothing);
    expect(find.widgetWithText(ListTile, '海淀'), findsOneWidget);
    expect(find.widgetWithText(ListTile, '朝阳'), findsOneWidget);
  });

  testWidgets('分组可以重命名；重名被拒绝并提示，原名不变', (tester) async {
    useTallView(tester);
    final app = await pumpRoostApp(tester);
    final repository = ListingRepository(app.database);
    await createGroupForTest(tester, repository, '海淀');
    await createGroupForTest(tester, repository, '朝阳');
    await tester.pumpAndSettle();
    await tester.tap(find.text('分组列表'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('重命名分组「海淀」'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(TextField, '海淀'), findsOneWidget);

    await tester.enterText(find.widgetWithText(TextField, '分组名称'), '朝阳');
    await tester.tap(find.text('保存'));
    await tester.pumpAndSettle();
    expect(find.text('分组名称已存在'), findsOneWidget);
    expect(find.widgetWithText(ListTile, '海淀'), findsOneWidget);

    await tester.enterText(find.widgetWithText(TextField, '分组名称'), '海淀区');
    await tester.tap(find.text('保存'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(TextField, '分组名称'), findsNothing);
    expect(find.widgetWithText(ListTile, '海淀区'), findsOneWidget);
    expect(find.widgetWithText(ListTile, '海淀'), findsNothing);
    expect(find.widgetWithText(ListTile, '朝阳'), findsOneWidget);
  });

  testWidgets('删除分组只解除归属：房源还在，可按未分组筛选，分组可多选', (tester) async {
    useTallView(tester);
    final app = await pumpRoostApp(tester);
    final repository = ListingRepository(app.database);
    final haidian = await createGroupForTest(tester, repository, '海淀');
    final chaoyang = await createGroupForTest(tester, repository, '朝阳');
    await saveListingForTest(
      tester,
      repository,
      ListingDraft(name: '两套都进', groupIds: [haidian, chaoyang]),
    );
    await saveListingForTest(
      tester,
      repository,
      ListingDraft(name: '只进海淀', groupIds: [haidian]),
    );
    await saveListingForTest(tester, repository, ListingDraft(name: '没有分组'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('分组列表'));
    await tester.pumpAndSettle();

    // 先取消一次确认：分组保留。
    await tester.tap(find.byTooltip('删除分组「海淀」'));
    await tester.pumpAndSettle();
    expect(find.text('删除后，房源仍会保留，只是不再属于这个分组。'), findsOneWidget);
    await tester.tap(find.text('取消'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(ListTile, '海淀'), findsOneWidget);

    await tester.tap(find.byTooltip('删除分组「海淀」'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('删除'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(ListTile, '海淀'), findsNothing);
    expect(find.widgetWithText(ListTile, '朝阳'), findsOneWidget);

    await tester.tap(find.text('房源列表'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(FilterChip, '海淀'), findsNothing);
    expect(find.text('两套都进'), findsOneWidget);
    expect(find.text('只进海淀'), findsOneWidget);
    expect(find.text('没有分组'), findsOneWidget);
    expect(find.text('所属分组 朝阳'), findsOneWidget);
    expect(find.text('所属分组 未分组'), findsNWidgets(2));

    // 只选「未分组」：筛出没有分组的两套，仍在朝阳里的那套不出现。
    await tester.tap(find.widgetWithText(FilterChip, '未分组'));
    await tester.pumpAndSettle();
    expect(find.text('两套都进'), findsNothing);
    expect(find.text('只进海淀'), findsOneWidget);
    expect(find.text('没有分组'), findsOneWidget);

    // 再选上「朝阳」：多选是并集，三套都出现。
    await tester.tap(find.widgetWithText(FilterChip, '朝阳'));
    await tester.pumpAndSettle();
    expect(find.text('两套都进'), findsOneWidget);
    expect(find.text('只进海淀'), findsOneWidget);
    expect(find.text('没有分组'), findsOneWidget);
  });

  testWidgets('筛选没有匹配房源时显示空结果提示，清空筛选后恢复', (tester) async {
    useTallView(tester);
    final app = await pumpRoostApp(tester);
    final repository = ListingRepository(app.database);
    final haidian = await createGroupForTest(tester, repository, '海淀');
    final chaoyang = await createGroupForTest(tester, repository, '朝阳');
    await saveListingForTest(
      tester,
      repository,
      ListingDraft(name: '海淀的房子', groupIds: [haidian]),
    );
    await saveListingForTest(
      tester,
      repository,
      ListingDraft(name: '朝阳的房子', groupIds: [chaoyang]),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(FilterChip, '海淀'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilterChip, '朝阳'));
    await tester.pumpAndSettle();

    // 同时选两个分组是并集，两套都在。
    expect(find.text('海淀的房子'), findsOneWidget);
    expect(find.text('朝阳的房子'), findsOneWidget);

    // 取消海淀，只留朝阳。
    await tester.tap(find.widgetWithText(FilterChip, '海淀'));
    await tester.pumpAndSettle();
    expect(find.text('海淀的房子'), findsNothing);
    expect(find.text('朝阳的房子'), findsOneWidget);

    // 改成只选「未分组」：两套都有分组，因此没有匹配。
    await tester.tap(find.widgetWithText(FilterChip, '朝阳'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilterChip, '未分组'));
    await tester.pumpAndSettle();
    expect(find.text('没有符合条件的房源'), findsOneWidget);
    expect(find.text('海淀的房子'), findsNothing);
    expect(find.text('朝阳的房子'), findsNothing);

    await tester.tap(find.widgetWithText(FilterChip, '未分组'));
    await tester.pumpAndSettle();
    expect(find.text('海淀的房子'), findsOneWidget);
    expect(find.text('朝阳的房子'), findsOneWidget);
  });

  testWidgets('分组很多、名称很长时筛选栏可以横向滚动，不挤掉房源列表', (tester) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final app = await pumpRoostApp(tester);
    final repository = ListingRepository(app.database);
    for (var i = 1; i <= 12; i++) {
      await createGroupForTest(tester, repository, '第$i个非常长的分组名称');
    }
    await saveListingForTest(tester, repository, ListingDraft(name: '阳光里两居'));
    await tester.pumpAndSettle();

    // 筛选栏不会把列表挤出屏幕。
    expect(find.text('阳光里两居'), findsOneWidget);

    // 滚到横向最右边的分组也能点到，筛选生效。
    final lastChip = find.widgetWithText(FilterChip, '第12个非常长的分组名称');
    await tester.ensureVisible(lastChip);
    await tester.pumpAndSettle();
    await tester.tap(lastChip);
    await tester.pumpAndSettle();
    expect(find.text('阳光里两居'), findsNothing);
    expect(find.text('没有符合条件的房源'), findsOneWidget);
  });
}
