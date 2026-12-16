import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:roost/data/repositories/listing_repository.dart';
import 'package:roost/domain/listing_enums.dart';

import '../support/roost_app_harness.dart';

Finder textField(String label) => find.widgetWithText(TextFormField, label);

Finder dropdownField(String label) => find.ancestor(
  of: find.text(label),
  matching: find.byType(DropdownButtonFormField<Object>),
);

Future<void> openCostsSection(WidgetTester tester) async {
  await tester.tap(find.text('新建房源'));
  await tester.pumpAndSettle();
  final title = find.text('费用与租约条款');
  await tester.ensureVisible(title);
  await tester.pumpAndSettle();
  await tester.tap(title);
  await tester.pumpAndSettle();
}

Future<void> enterField(WidgetTester tester, String label, String value) async {
  final finder = textField(label);
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.enterText(finder, value);
  await tester.pump();
}

Future<void> selectOption(
  WidgetTester tester,
  String label,
  String option,
) async {
  final finder = dropdownField(label);
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
  await tester.tap(find.text(option).last);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('费用与租约条款的标量字段能录入，保存后详情页展示一致', (tester) async {
    await pumpRoostApp(tester);
    await openCostsSection(tester);

    await enterField(tester, '名称', '费用测试');
    expect(find.text('已填 1/5'), findsOneWidget);
    await enterField(tester, '月租', '5200');
    expect(find.text('已填 2/5'), findsOneWidget);
    await enterField(tester, '押金月数', '2');
    await enterField(tester, '付款周期月数', '3');
    await selectOption(tester, '水费计费方式', '民用');
    await enterField(tester, '水费单价', '5.5');
    await enterField(tester, '水费月均估算', '60');
    await selectOption(tester, '电费计费方式', '商用');
    await enterField(tester, '电费单价', '1.2');
    await enterField(tester, '电费月均估算', '180');
    await selectOption(tester, '中介费类型', '比例');
    await enterField(tester, '中介费数值', '0.5');
    await enterField(tester, '最短起租期', '12');

    final now = DateTime.now();
    final pickedDate = DateTime(now.year, now.month, 15);
    final pickedDateText =
        '${pickedDate.year}-${pickedDate.month.toString().padLeft(2, '0')}-${pickedDate.day.toString().padLeft(2, '0')}';
    final dateField = textField('可入住日期');
    await tester.ensureVisible(dateField);
    await tester.pumpAndSettle();
    await tester.tap(dateField);
    await tester.pumpAndSettle();
    await tester.tap(find.text('15'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('确定'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('保存'));
    await tester.pumpAndSettle();

    expect(find.text('房源详情'), findsOneWidget);
    expect(find.text('5200 元'), findsOneWidget);
    expect(find.text('2'), findsOneWidget);
    expect(find.text('3'), findsOneWidget);
    expect(find.text('民用'), findsOneWidget);
    expect(find.text('5.5'), findsOneWidget);
    expect(find.text('60 元'), findsOneWidget);
    expect(find.text('商用'), findsOneWidget);
    expect(find.text('1.2'), findsOneWidget);
    expect(find.text('180 元'), findsOneWidget);
    expect(find.text('比例'), findsOneWidget);
    expect(find.text('0.5'), findsOneWidget);
    expect(find.text('12 月'), findsOneWidget);
    expect(find.text(pickedDateText), findsOneWidget);
  });

  testWidgets('额外固定费用可以增删，保存后详情页只显示保留下来的条目，空行丢掉', (tester) async {
    await pumpRoostApp(tester);
    await openCostsSection(tester);
    await enterField(tester, '名称', '费用清单');
    await enterField(tester, '月租', '3000');

    Future<void> addFee() async {
      final button = find.text('添加固定费用');
      await tester.ensureVisible(button);
      await tester.pumpAndSettle();
      await tester.tap(button);
      await tester.pumpAndSettle();
    }

    Future<void> enterFeeField(int index, String label, String value) async {
      final finder = textField(label).at(index);
      await tester.ensureVisible(finder);
      await tester.pumpAndSettle();
      await tester.enterText(finder, value);
      await tester.pump();
    }

    Future<void> selectFeePeriod(int index, String option) async {
      final finder = dropdownField('周期').at(index);
      await tester.ensureVisible(finder);
      await tester.pumpAndSettle();
      await tester.tap(finder);
      await tester.pumpAndSettle();
      await tester.tap(find.text(option).last);
      await tester.pumpAndSettle();
    }

    await addFee();
    expect(find.byTooltip('删除固定费用'), findsOneWidget);
    await enterFeeField(0, '费用名称', '物业费');
    await enterFeeField(0, '金额', '180');
    await selectFeePeriod(0, '每月');
    expect(find.text('已填 2/5'), findsOneWidget);

    await addFee();
    await enterFeeField(1, '费用名称', '临时费用');
    await enterFeeField(1, '金额', '50');
    await selectFeePeriod(1, '每季');

    await tester.ensureVisible(find.byTooltip('删除固定费用').last);
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('删除固定费用').last);
    await tester.pumpAndSettle();
    expect(find.byTooltip('删除固定费用'), findsOneWidget);

    // 再添加一条什么都不填的空行，保存时丢掉。
    await addFee();
    expect(find.byTooltip('删除固定费用'), findsNWidgets(2));

    await tester.tap(find.text('保存'));
    await tester.pumpAndSettle();

    expect(find.text('房源详情'), findsOneWidget);
    expect(find.text('物业费'), findsOneWidget);
    expect(find.text('180 元'), findsOneWidget);
    expect(find.text('每月'), findsOneWidget);
    expect(find.text('临时费用'), findsNothing);
    expect(find.text('50 元'), findsNothing);
    expect(find.text('每季'), findsNothing);

    // 编辑时载回来的也只有保留下来的那条。
    await tester.tap(find.text('编辑'));
    await tester.pumpAndSettle();
    final title = find.text('费用与租约条款');
    await tester.ensureVisible(title);
    await tester.pumpAndSettle();
    await tester.tap(title);
    await tester.pumpAndSettle();
    expect(find.byTooltip('删除固定费用'), findsOneWidget);
    final nameWidget = tester.widget<TextFormField>(textField('费用名称'));
    expect(nameWidget.controller?.text, '物业费');
    final amountWidget = tester.widget<TextFormField>(textField('金额'));
    expect(amountWidget.controller?.text, '180');
  });

  testWidgets('详情页显示月均总成本和首月总支出', (tester) async {
    final app = await pumpRoostApp(tester);
    await tester.runAsync(
      () => ListingRepository(app.database).saveListing(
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
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('完整费用'));
    await tester.pumpAndSettle();

    expect(find.text('月均总成本'), findsOneWidget);
    expect(find.text('首月总支出'), findsOneWidget);
    expect(find.text('5920 元'), findsOneWidget);
    expect(find.text('31780 元'), findsOneWidget);
  });

  testWidgets('缺必需输入时显示无法计算并注明缺哪一项，缺水电估算时标未含水电', (tester) async {
    final app = await pumpRoostApp(tester);
    final repository = ListingRepository(app.database);
    Future<void> save(ListingDraft draft) async {
      await tester.runAsync(() => repository.saveListing(draft));
      await tester.pump();
    }

    await save(ListingDraft(name: '缺月租'));
    await save(
      ListingDraft(
        name: '未含水电',
        monthlyRent: 3000,
        depositMonths: 1,
        paymentCycleMonths: 3,
        waterMonthlyEstimate: 60,
      ),
    );
    await save(
      ListingDraft(
        name: '固定费用不全',
        monthlyRent: 3000,
        depositMonths: 1,
        paymentCycleMonths: 3,
        extraFees: [ExtraFeeDraft(name: '物业费', period: FeePeriod.monthly)],
      ),
    );
    await tester.pumpAndSettle();

    Future<void> openListing(String name) async {
      final finder = find.text(name);
      await tester.ensureVisible(finder);
      await tester.pumpAndSettle();
      await tester.tap(finder);
      await tester.pumpAndSettle();
    }

    Future<void> goBack() async {
      await tester.tap(find.byTooltip('返回'));
      await tester.pumpAndSettle();
    }

    await openListing('缺月租');
    expect(find.text('月均总成本'), findsOneWidget);
    expect(find.text('首月总支出'), findsOneWidget);
    expect(find.text('无法计算（缺月租）'), findsOneWidget);
    expect(find.text('无法计算（缺月租、押金月数、付款周期月数）'), findsOneWidget);
    await goBack();

    await openListing('未含水电');
    expect(find.text('3000 元（未含水电）'), findsOneWidget);
    expect(find.text('12000 元'), findsOneWidget);
    await goBack();

    await openListing('固定费用不全');
    expect(find.text('无法计算（缺「物业费」的金额）'), findsNWidgets(2));
  });
}
