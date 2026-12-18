import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:roost/data/repositories/listing_repository.dart';
import 'package:roost/domain/listing_enums.dart';

import '../support/form_helpers.dart';
import '../support/roost_app_harness.dart';

Future<void> expandSection(WidgetTester tester, String title) async {
  final finder = find.text(title);
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

String controllerText(WidgetTester tester, Finder field) {
  final widget = tester.widget<TextFormField>(field);
  return widget.controller?.text ?? '';
}

Future<void> tapVisible(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

Future<void> tapRecentValue(WidgetTester tester, String tooltip) async {
  await tapVisible(tester, find.byTooltip(tooltip));
}

void main() {
  testWidgets('先保存一条填过这些字段的房源，再新建时可以选到上一次用过的值', (tester) async {
    final app = await pumpRoostApp(tester);
    await saveListingForTest(
      tester,
      ListingRepository(app.database),
      ListingDraft(
        name: '上次的房源',
        depositMonths: 2,
        paymentCycleMonths: 3,
        waterBillingMethod: BillingMethod.residential,
        waterUnitPrice: 5.5,
        electricityBillingMethod: BillingMethod.commercial,
        electricityUnitPrice: 1.2,
        agencyFeeType: AgencyFeeType.ratio,
        agencyFeeValue: 0.5,
        sources: [
          ListingSourceDraft(platform: '贝壳', linkOrNote: 'https://ke.com/1'),
        ],
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('新建房源'));
    await tester.pumpAndSettle();
    await enterField(tester, '名称', '新建的房源');
    await expandSection(tester, '费用与租约条款');

    expect(find.text('最近用过'), findsWidgets);

    await tapRecentValue(tester, '最近用过的押金月数：2');
    expect(controllerText(tester, textField('押金月数')), '2');

    await tapRecentValue(tester, '最近用过的付款周期月数：3');
    expect(controllerText(tester, textField('付款周期月数')), '3');

    await tapRecentValue(tester, '最近用过的水费计费方式：民用');
    expect(
      find.descendant(of: dropdownField('水费计费方式'), matching: find.text('民用')),
      findsOneWidget,
    );

    await tapRecentValue(tester, '最近用过的水费单价：5.5');
    expect(controllerText(tester, textField('水费单价')), '5.5');

    await tapRecentValue(tester, '最近用过的电费计费方式：商用');
    expect(
      find.descendant(of: dropdownField('电费计费方式'), matching: find.text('商用')),
      findsOneWidget,
    );

    await tapRecentValue(tester, '最近用过的电费单价：1.2');
    expect(controllerText(tester, textField('电费单价')), '1.2');

    await tapRecentValue(tester, '最近用过的中介费类型：比例');
    expect(
      find.descendant(of: dropdownField('中介费类型'), matching: find.text('比例')),
      findsOneWidget,
    );

    await tapRecentValue(tester, '最近用过的中介费数值：0.5');
    expect(controllerText(tester, textField('中介费数值')), '0.5');

    // 来源清单的每一行都能选最近用过的平台。
    await tapVisible(tester, find.text('添加来源'));
    await tapVisible(tester, find.text('添加来源'));
    final platformChips = find.byTooltip('最近用过的平台：贝壳');
    expect(platformChips, findsNWidgets(2));
    await tapVisible(tester, platformChips.last);
    expect(controllerText(tester, textField('平台').at(1)), '贝壳');

    await tester.tap(find.text('保存'));
    await tester.pumpAndSettle();

    expect(find.text('房源详情'), findsOneWidget);
    expect(find.text('新建的房源'), findsOneWidget);
    expect(find.text('2'), findsOneWidget);
    expect(find.text('3'), findsOneWidget);
    expect(find.text('民用'), findsOneWidget);
    expect(find.text('5.5'), findsOneWidget);
    expect(find.text('商用'), findsOneWidget);
    expect(find.text('1.2'), findsOneWidget);
    expect(find.text('比例'), findsOneWidget);
    expect(find.text('0.5'), findsOneWidget);
    expect(find.text('贝壳'), findsOneWidget);
  });

  testWidgets('没有历史值时快捷值不出现，字段照常输入和保存', (tester) async {
    await pumpRoostApp(tester);
    await tester.tap(find.text('新建房源'));
    await tester.pumpAndSettle();
    await enterField(tester, '名称', '没有历史');
    await expandSection(tester, '费用与租约条款');

    expect(find.text('最近用过'), findsNothing);
    expect(find.byTooltip('最近用过的押金月数：2'), findsNothing);

    await enterField(tester, '押金月数', '4');
    await selectOption(tester, '水费计费方式', '包月');
    await enterField(tester, '水费单价', '4.8');
    await tapVisible(tester, find.text('添加来源'));
    await enterField(tester, '平台', '闲鱼');
    expect(find.text('最近用过'), findsNothing);

    await tester.tap(find.text('保存'));
    await tester.pumpAndSettle();

    expect(find.text('房源详情'), findsOneWidget);
    expect(find.text('4'), findsOneWidget);
    expect(find.text('包月'), findsOneWidget);
    expect(find.text('4.8'), findsOneWidget);
    expect(find.text('闲鱼'), findsOneWidget);
  });

  testWidgets('快捷值只是建议，仍然可以输入或选择其他值', (tester) async {
    final app = await pumpRoostApp(tester);
    await saveListingForTest(
      tester,
      ListingRepository(app.database),
      ListingDraft(
        name: '历史房源',
        depositMonths: 2,
        paymentCycleMonths: 3,
        waterBillingMethod: BillingMethod.residential,
        waterUnitPrice: 5.5,
        electricityBillingMethod: BillingMethod.commercial,
        electricityUnitPrice: 1.2,
        agencyFeeType: AgencyFeeType.ratio,
        agencyFeeValue: 0.5,
        sources: [ListingSourceDraft(platform: '贝壳')],
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('新建房源'));
    await tester.pumpAndSettle();
    await enterField(tester, '名称', '自定义的值');
    await expandSection(tester, '费用与租约条款');
    expect(find.byTooltip('最近用过的押金月数：2'), findsOneWidget);

    await enterField(tester, '押金月数', '6');
    await enterField(tester, '付款周期月数', '1');
    await selectOption(tester, '水费计费方式', '商用');
    await enterField(tester, '水费单价', '2.2');
    await selectOption(tester, '电费计费方式', '包月');
    await enterField(tester, '电费单价', '3.3');
    await selectOption(tester, '中介费类型', '金额');
    await enterField(tester, '中介费数值', '2000');

    await tapVisible(tester, find.text('添加来源'));
    await enterField(tester, '平台', '豆瓣');

    await tester.tap(find.text('保存'));
    await tester.pumpAndSettle();

    expect(find.text('房源详情'), findsOneWidget);
    expect(find.text('6'), findsOneWidget);
    expect(find.text('1'), findsOneWidget);
    expect(find.text('商用'), findsOneWidget);
    expect(find.text('2.2'), findsOneWidget);
    expect(find.text('包月'), findsOneWidget);
    expect(find.text('3.3'), findsOneWidget);
    expect(find.text('金额'), findsOneWidget);
    expect(find.text('2000'), findsOneWidget);
    expect(find.text('豆瓣'), findsOneWidget);

    expect(find.text('民用'), findsNothing);
    expect(find.text('5.5'), findsNothing);
    expect(find.text('比例'), findsNothing);
    expect(find.text('0.5'), findsNothing);
    expect(find.text('贝壳'), findsNothing);
  });

  testWidgets('编辑已有房源时也能用最近用过的值', (tester) async {
    useTallView(tester);
    final app = await pumpRoostApp(tester);
    final repository = ListingRepository(app.database);
    await saveListingForTest(
      tester,
      repository,
      ListingDraft(
        name: '要编辑的房源',
        depositMonths: 1,
        waterBillingMethod: BillingMethod.residential,
        sources: [ListingSourceDraft(platform: '贝壳')],
      ),
    );
    await saveListingForTest(
      tester,
      repository,
      ListingDraft(
        name: '最近保存的房源',
        depositMonths: 2,
        waterBillingMethod: BillingMethod.commercial,
        sources: [ListingSourceDraft(platform: '豆瓣')],
      ),
    );
    await tester.pumpAndSettle();

    await tapVisible(tester, find.text('要编辑的房源'));
    expect(find.text('房源详情'), findsOneWidget);
    await tester.tap(find.text('编辑'));
    await tester.pumpAndSettle();
    expect(find.text('编辑房源'), findsOneWidget);

    await expandSection(tester, '费用与租约条款');
    await tapRecentValue(tester, '最近用过的押金月数：2');
    expect(controllerText(tester, textField('押金月数')), '2');
    await tapRecentValue(tester, '最近用过的水费计费方式：商用');
    expect(
      find.descendant(of: dropdownField('水费计费方式'), matching: find.text('商用')),
      findsOneWidget,
    );

    await tapVisible(tester, find.byTooltip('最近用过的平台：豆瓣'));
    expect(controllerText(tester, textField('平台')), '豆瓣');

    await tester.tap(find.text('保存'));
    await tester.pumpAndSettle();

    expect(find.text('房源详情'), findsOneWidget);
    expect(find.text('要编辑的房源'), findsOneWidget);
    expect(find.text('2'), findsOneWidget);
    expect(find.text('商用'), findsOneWidget);
    expect(find.text('豆瓣'), findsOneWidget);
    expect(find.text('贝壳'), findsNothing);
  });

  testWidgets('超过 5 个历史值时快捷值全部显示', (tester) async {
    useTallView(tester);
    final app = await pumpRoostApp(tester);
    final repository = ListingRepository(app.database);
    for (var i = 1; i <= 6; i++) {
      await saveListingForTest(
        tester,
        repository,
        ListingDraft(name: '历史$i', depositMonths: i),
      );
    }
    await tester.pumpAndSettle();

    await tester.tap(find.text('新建房源'));
    await tester.pumpAndSettle();
    await enterField(tester, '名称', '新表单');
    await expandSection(tester, '费用与租约条款');

    for (var i = 1; i <= 6; i++) {
      expect(find.byTooltip('最近用过的押金月数：$i'), findsOneWidget);
    }
  });
}
