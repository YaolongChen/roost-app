import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../support/form_helpers.dart';
import '../support/roost_app_harness.dart';

Future<void> openSection(WidgetTester tester, String title) async {
  final finder = find.text(title);
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

Future<void> tapVisible(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

Future<void> enterFieldAt(
  WidgetTester tester,
  String label,
  int index,
  String value,
) async {
  final finder = find.widgetWithText(TextFormField, label).at(index);
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.enterText(finder, value);
  await tester.pump();
}

void main() {
  testWidgets('室内配置与现场验房的等级、数值和备注保存后详情页展示一致', (tester) async {
    await pumpRoostApp(tester);
    await tester.tap(find.text('新建房源'));
    await tester.pumpAndSettle();
    await enterField(tester, '名称', '验房记录');
    await openSection(tester, '室内配置与现场验房');

    await enterField(tester, '采光白天等级', '4');
    await enterField(tester, '采光白天照度', '320.5');
    await enterField(tester, '采光白天备注', '下午有直射光');
    await enterField(tester, '采光夜间等级', '2');
    await enterField(tester, '采光夜间照度', '35');
    await enterField(tester, '采光夜间备注', '路灯偏暗');
    await enterField(tester, '噪音白天等级', '3');
    await enterField(tester, '噪音白天分贝', '52.5');
    await enterField(tester, '噪音白天备注', '临主路');
    await enterField(tester, '噪音夜间等级', '5');
    await enterField(tester, '噪音夜间分贝', '68');
    await enterField(tester, '噪音夜间备注', '夜间车流明显');
    await enterField(tester, '卫生状况等级', '4');
    await enterField(tester, '卫生状况备注', '厨房油渍少');
    await enterField(tester, '水压等级', '3');
    await enterField(tester, '水压备注', '顶层水压一般');
    await enterField(tester, '排水等级', '1');
    await enterField(tester, '排水备注', '下水通畅');

    expect(find.text('已填 2/5'), findsOneWidget);
    await tester.tap(find.text('保存'));
    await tester.pumpAndSettle();

    expect(find.text('房源详情'), findsOneWidget);
    expect(find.text('320.5 lux'), findsOneWidget);
    expect(find.text('35 lux'), findsOneWidget);
    expect(find.text('52.5 dB'), findsOneWidget);
    expect(find.text('68 dB'), findsOneWidget);
    expect(find.text('下午有直射光'), findsOneWidget);
    expect(find.text('路灯偏暗'), findsOneWidget);
    expect(find.text('临主路'), findsOneWidget);
    expect(find.text('夜间车流明显'), findsOneWidget);
    expect(find.text('厨房油渍少'), findsOneWidget);
    expect(find.text('顶层水压一般'), findsOneWidget);
    expect(find.text('下水通畅'), findsOneWidget);
    expect(find.text('4'), findsNWidgets(2));
    expect(find.text('2'), findsOneWidget);
    expect(find.text('3'), findsNWidgets(2));
    expect(find.text('5'), findsOneWidget);
    expect(find.text('1'), findsOneWidget);

    // 编辑时数值都回填。
    await tester.tap(find.text('编辑'));
    await tester.pumpAndSettle();
    await openSection(tester, '室内配置与现场验房');
    expect(
      tester.widget<TextFormField>(textField('采光夜间照度')).controller?.text,
      '35',
    );
    expect(
      tester.widget<TextFormField>(textField('噪音夜间分贝')).controller?.text,
      '68',
    );
  });

  testWidgets('家电清单可从预设项勾选、添加自定义项并记录数量，保存后详情页展示一致', (tester) async {
    await pumpRoostApp(tester);
    await tester.tap(find.text('新建房源'));
    await tester.pumpAndSettle();
    await enterField(tester, '名称', '家电记录');
    await openSection(tester, '室内配置与现场验房');

    for (final preset in [
      '空调',
      '冰箱',
      '洗衣机',
      '热水器',
      '电视',
      '微波炉',
      '燃气灶',
      '抽油烟机',
      '洗碗机',
      '烘干机',
    ]) {
      expect(find.text(preset), findsOneWidget, reason: '预设项里应该有$preset');
    }
    expect(find.text('已填 1/5'), findsOneWidget);

    await tapVisible(tester, find.text('空调'));
    await tapVisible(tester, find.text('洗衣机'));
    expect(find.text('已填 2/5'), findsOneWidget);

    // 默认数量是 1，空调改成 2。
    final quantities = find.widgetWithText(TextFormField, '数量');
    expect(quantities, findsNWidgets(2));
    await tester.ensureVisible(quantities.at(0));
    await tester.pumpAndSettle();
    await tester.enterText(quantities.at(0), '2');
    await tester.pump();

    // 添加自定义项：投影仪 3 台。
    await tapVisible(tester, find.text('添加家电'));
    expect(find.widgetWithText(TextFormField, '家电名称'), findsNWidgets(3));
    final customName = find.widgetWithText(TextFormField, '家电名称').at(2);
    await tester.ensureVisible(customName);
    await tester.pumpAndSettle();
    await tester.enterText(customName, '投影仪');
    await tester.pump();
    final customQuantity = find.widgetWithText(TextFormField, '数量').at(2);
    await tester.ensureVisible(customQuantity);
    await tester.pumpAndSettle();
    await tester.enterText(customQuantity, '3');
    await tester.pump();

    // 再添加一条自定义项然后删掉，最后留一条空行保存时丢掉。
    await tapVisible(tester, find.text('添加家电'));
    final removedName = find.widgetWithText(TextFormField, '家电名称').at(3);
    await tester.ensureVisible(removedName);
    await tester.pumpAndSettle();
    await tester.enterText(removedName, '风扇');
    await tester.pump();
    await tapVisible(tester, find.byTooltip('删除家电').last);
    expect(find.widgetWithText(TextFormField, '家电名称'), findsNWidgets(3));
    expect(find.text('风扇'), findsNothing);

    await tapVisible(tester, find.text('添加家电'));
    expect(find.widgetWithText(TextFormField, '家电名称'), findsNWidgets(4));

    await tester.tap(find.text('保存'));
    await tester.pumpAndSettle();

    expect(find.text('房源详情'), findsOneWidget);
    expect(find.text('家电清单'), findsOneWidget);
    expect(find.text('空调 ×2'), findsOneWidget);
    expect(find.text('洗衣机 ×1'), findsOneWidget);
    expect(find.text('投影仪 ×3'), findsOneWidget);
    expect(find.text('风扇'), findsNothing);

    // 编辑时空行已经丢掉，名称和数量都回填了。
    await tester.tap(find.text('编辑'));
    await tester.pumpAndSettle();
    await openSection(tester, '室内配置与现场验房');
    final names = find.widgetWithText(TextFormField, '家电名称');
    expect(names, findsNWidgets(3));
    expect(
      [
        for (final field in tester.widgetList<TextFormField>(names))
          field.controller?.text,
      ],
      ['空调', '洗衣机', '投影仪'],
    );
    final savedQuantities = find.widgetWithText(TextFormField, '数量');
    expect(
      [
        for (final field in tester.widgetList<TextFormField>(savedQuantities))
          field.controller?.text,
      ],
      ['2', '1', '3'],
    );
  });

  testWidgets('多媒体与主观决策：出租方印象、优缺点列表和综合评分保存后详情页展示一致', (tester) async {
    await pumpRoostApp(tester);
    await tester.tap(find.text('新建房源'));
    await tester.pumpAndSettle();
    await enterField(tester, '名称', '主观判断');
    await openSection(tester, '多媒体与主观决策');

    // 空的优缺点行不算这一分区已填。
    await tapVisible(tester, find.text('添加优点'));
    expect(find.text('已填 1/5'), findsOneWidget);
    await enterFieldAt(tester, '优点条目', 0, '采光好');
    expect(find.text('已填 2/5'), findsOneWidget);

    await tapVisible(tester, find.text('添加优点'));
    await enterFieldAt(tester, '优点条目', 1, '离地铁近');
    await tapVisible(tester, find.text('添加优点'));
    await enterFieldAt(tester, '优点条目', 2, '临时优点');
    await tapVisible(tester, find.byTooltip('删除优点').last);
    expect(find.byTooltip('删除优点'), findsNWidgets(2));

    await tapVisible(tester, find.text('添加缺点'));
    await enterFieldAt(tester, '缺点条目', 0, '夜间噪音大');
    await enterField(tester, '出租方印象', '说话直接，维修响应快');
    await enterField(tester, '综合评分', '8');

    await tester.tap(find.text('保存'));
    await tester.pumpAndSettle();

    expect(find.text('房源详情'), findsOneWidget);
    expect(find.text('说话直接，维修响应快'), findsOneWidget);
    expect(find.text('采光好'), findsOneWidget);
    expect(find.text('离地铁近'), findsOneWidget);
    expect(find.text('临时优点'), findsNothing);
    expect(find.text('夜间噪音大'), findsOneWidget);
    expect(find.text('8 分'), findsOneWidget);
  });

  testWidgets('等级和综合评分有范围校验，综合评分和空行可以留空', (tester) async {
    await pumpRoostApp(tester);
    await tester.tap(find.text('新建房源'));
    await tester.pumpAndSettle();
    await enterField(tester, '名称', '范围校验');
    await openSection(tester, '室内配置与现场验房');
    await enterField(tester, '采光白天等级', '6');
    await openSection(tester, '多媒体与主观决策');
    await enterField(tester, '综合评分', '11');

    await tester.tap(find.text('保存'));
    await tester.pumpAndSettle();
    expect(find.text('新建房源'), findsOneWidget);
    expect(find.text('请输入 1 到 5 的整数'), findsOneWidget);
    expect(find.text('请输入 1 到 10 的整数'), findsOneWidget);

    await enterField(tester, '采光白天等级', '5');
    await enterField(tester, '综合评分', '');
    await tapVisible(tester, find.text('添加优点'));
    await tapVisible(tester, find.text('添加缺点'));

    await tester.tap(find.text('保存'));
    await tester.pumpAndSettle();
    expect(find.text('房源详情'), findsOneWidget);
    expect(find.text('5'), findsOneWidget);

    // 编辑时综合评分是空的，空行也已经丢掉。
    await tester.tap(find.text('编辑'));
    await tester.pumpAndSettle();
    await openSection(tester, '多媒体与主观决策');
    expect(
      tester.widget<TextFormField>(textField('综合评分')).controller?.text,
      isEmpty,
    );
    expect(find.widgetWithText(TextFormField, '优点条目'), findsNothing);
    expect(find.widgetWithText(TextFormField, '缺点条目'), findsNothing);

    // 可选数值留空也能保存。
    await openSection(tester, '室内配置与现场验房');
    expect(
      tester.widget<TextFormField>(textField('采光白天照度')).controller?.text,
      isEmpty,
    );
    expect(
      tester.widget<TextFormField>(textField('噪音白天分贝')).controller?.text,
      isEmpty,
    );
  });

  testWidgets('折叠后的分区仍会校验，非法等级和家电数量不能保存', (tester) async {
    await pumpRoostApp(tester);
    await tester.tap(find.text('新建房源'));
    await tester.pumpAndSettle();
    await enterField(tester, '名称', '折叠校验');
    await openSection(tester, '室内配置与现场验房');
    await enterField(tester, '采光白天等级', '6');
    await tapVisible(tester, find.text('空调'));
    final quantity = find.widgetWithText(TextFormField, '数量').first;
    await tester.ensureVisible(quantity);
    await tester.pumpAndSettle();
    await tester.enterText(quantity, '0');
    await tester.pump();

    // 折叠分区后保存，仍应被表单校验拦住，而不是走到仓储报「保存失败」。
    await tapVisible(tester, find.text('室内配置与现场验房'));
    expect(find.text('采光白天等级'), findsNothing);
    await tester.tap(find.text('保存'));
    await tester.pumpAndSettle();
    expect(find.text('新建房源'), findsOneWidget);
    expect(find.text('房源详情'), findsNothing);
    expect(find.text('保存失败'), findsNothing);
    await openSection(tester, '室内配置与现场验房');
    expect(find.text('请输入 1 到 5 的整数'), findsOneWidget);
    expect(find.text('请输入正整数'), findsOneWidget);

    // 只修好等级、数量仍是 0 时，折叠后保存同样被拦住。
    await enterField(tester, '采光白天等级', '5');
    await tapVisible(tester, find.text('室内配置与现场验房'));
    await tester.tap(find.text('保存'));
    await tester.pumpAndSettle();
    expect(find.text('新建房源'), findsOneWidget);
    expect(find.text('保存失败'), findsNothing);

    await openSection(tester, '室内配置与现场验房');
    await enterFieldAt(tester, '数量', 0, '2');
    await tapVisible(tester, find.text('室内配置与现场验房'));
    await tester.tap(find.text('保存'));
    await tester.pumpAndSettle();
    expect(find.text('房源详情'), findsOneWidget);
    expect(find.text('空调 ×2'), findsOneWidget);
    expect(find.text('5'), findsOneWidget);
  });
}
