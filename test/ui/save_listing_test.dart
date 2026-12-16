import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../support/roost_app_harness.dart';

void main() {
  testWidgets('只填名称保存后，房源出现在列表里，看房状态是待看，未填的字段显示未填', (tester) async {
    await pumpRoostApp(tester);

    await tester.tap(find.text('新建房源'));
    await tester.pumpAndSettle();

    await tester.enterText(find.widgetWithText(TextFormField, '名称'), '阳光里两居');
    await tester.tap(find.text('保存'));
    await tester.pumpAndSettle();

    // 保存后先进入详情页：名称、默认看房状态都在，没填的字段显示未填。
    expect(find.text('房源详情'), findsOneWidget);
    expect(find.text('阳光里两居'), findsOneWidget);
    expect(find.text('待看'), findsOneWidget);
    expect(find.text('未填'), findsWidgets);

    await tester.tap(find.byTooltip('返回'));
    await tester.pumpAndSettle();

    expect(find.text('阳光里两居'), findsOneWidget);
    expect(find.text('待看'), findsOneWidget);
    expect(find.text('月租 未填'), findsOneWidget);
    expect(find.text('户型 未填'), findsOneWidget);
    expect(find.text('建筑面积 未填'), findsOneWidget);
    expect(find.text('综合评分 未填'), findsOneWidget);
  });

  testWidgets('名称为空或只有空白时不能保存，并给出提示', (tester) async {
    await pumpRoostApp(tester);

    await tester.tap(find.text('新建房源'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('保存'));
    await tester.pumpAndSettle();
    expect(find.text('请填写房源名称'), findsOneWidget);

    await tester.enterText(find.widgetWithText(TextFormField, '名称'), '   ');
    await tester.tap(find.text('保存'));
    await tester.pumpAndSettle();
    expect(find.text('请填写房源名称'), findsOneWidget);

    // 还停在表单上；退回列表，房源一条都没存进去。
    await tester.tap(find.byTooltip('返回'));
    await tester.pumpAndSettle();
    expect(find.text('还没有房源'), findsOneWidget);
  });
}
