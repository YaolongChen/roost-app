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
  testWidgets('录入两个分区的字段并保存后，详情页显示这些值', (tester) async {
    await pumpRoostApp(tester);

    await tester.tap(find.text('新建房源'));
    await tester.pumpAndSettle();

    // 单页长表单：五个分区都在，刚打开还没有填任何分区。
    expect(find.text('已填 0/5'), findsOneWidget);
    for (final title in [
      '基础概况与区位',
      '房屋物理参数',
      '费用与租约条款',
      '室内配置与现场验房',
      '多媒体与主观决策',
    ]) {
      expect(find.text(title), findsOneWidget);
    }

    // 基础概况与区位
    await enterField(tester, '名称', '阳光里两居');
    expect(find.text('已填 1/5'), findsOneWidget);

    await selectOption(tester, '出租类型', '整租');
    await selectOption(tester, '房东类型', '个人房东');
    await selectOption(tester, '看房状态', '考虑中');

    final now = DateTime.now();
    final pickedDate = DateTime(now.year, now.month, 15);
    final pickedDateText =
        '${pickedDate.year}-${pickedDate.month.toString().padLeft(2, '0')}-${pickedDate.day.toString().padLeft(2, '0')}';
    final dateField = textField('看房日期');
    await tester.ensureVisible(dateField);
    await tester.pumpAndSettle();
    await tester.tap(dateField);
    await tester.pumpAndSettle();
    await tester.tap(find.text('15'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('确定'));
    await tester.pumpAndSettle();

    await enterField(tester, '出租方姓名/称呼', '张先生');
    await enterField(tester, '出租方电话', '13800000000');
    await enterField(tester, '出租方微信', 'zhang_home');
    await enterField(tester, '出租方备注', '周末方便看房');

    await tester.ensureVisible(find.text('添加来源'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('添加来源'));
    await tester.pumpAndSettle();
    await enterField(tester, '平台', '贝壳');
    await enterField(tester, '链接或备注', 'https://ke.com/1');
    expect(find.text('已填 1/5'), findsOneWidget);

    // 房屋物理参数
    await enterField(tester, '建筑面积', '78.5');
    expect(find.text('已填 2/5'), findsOneWidget);
    await enterField(tester, '室', '3');
    await enterField(tester, '厅', '2');
    await enterField(tester, '卫', '1');
    await enterField(tester, '所在楼层', '6');
    await enterField(tester, '总楼层', '18');
    await selectOption(tester, '是否有电梯', '是');
    await selectOption(tester, '主采光朝向', '南');
    await selectOption(tester, '装修程度', '简装');
    await selectOption(tester, '阳台', '封闭');
    await selectOption(tester, '厨房', '开放式');
    await enterField(tester, '卫生间数量', '1');
    await selectOption(tester, '卫生间类型', '独立');
    await selectOption(tester, '干湿分离', '是');
    expect(find.text('已填 2/5'), findsOneWidget);

    await tester.tap(find.text('保存'));
    await tester.pumpAndSettle();

    // 保存后进入详情页，只读展示五个分区和刚录入的值。
    expect(find.text('房源详情'), findsOneWidget);
    expect(find.text('编辑'), findsOneWidget);
    for (final title in [
      '基础概况与区位',
      '房屋物理参数',
      '费用与租约条款',
      '室内配置与现场验房',
      '多媒体与主观决策',
    ]) {
      expect(find.text(title), findsOneWidget);
    }

    expect(find.text('阳光里两居'), findsOneWidget);
    expect(find.text('整租'), findsOneWidget);
    expect(find.text('个人房东'), findsOneWidget);
    expect(find.text('考虑中'), findsOneWidget);
    expect(find.text(pickedDateText), findsOneWidget);
    expect(find.text('张先生'), findsOneWidget);
    expect(find.text('13800000000'), findsOneWidget);
    expect(find.text('zhang_home'), findsOneWidget);
    expect(find.text('周末方便看房'), findsOneWidget);
    expect(find.text('贝壳'), findsOneWidget);
    expect(find.text('https://ke.com/1'), findsOneWidget);

    expect(find.text('78.5 平方米'), findsOneWidget);
    expect(find.text('6 层'), findsOneWidget);
    expect(find.text('18 层'), findsOneWidget);
    expect(find.text('是'), findsNWidgets(2));
    expect(find.text('南'), findsOneWidget);
    expect(find.text('简装'), findsOneWidget);
    expect(find.text('封闭'), findsOneWidget);
    expect(find.text('开放式'), findsOneWidget);
    expect(find.text('独立'), findsOneWidget);
    expect(find.text('3'), findsOneWidget);
    expect(find.text('2'), findsOneWidget);
    expect(find.text('1'), findsWidgets);

    // 列表页里的卡片不受影响。
    await tester.tap(find.byTooltip('返回'));
    await tester.pumpAndSettle();
    expect(find.text('阳光里两居'), findsOneWidget);
    expect(find.text('户型 3室2厅1卫'), findsOneWidget);
    expect(find.text('建筑面积 78.5 平方米'), findsOneWidget);
  });

  testWidgets('五个分区各自可以折叠和展开', (tester) async {
    await pumpRoostApp(tester);
    await tester.tap(find.text('新建房源'));
    await tester.pumpAndSettle();

    Future<void> tapSection(String title) async {
      final finder = find.text(title);
      await tester.ensureVisible(finder);
      await tester.pumpAndSettle();
      await tester.tap(finder);
      await tester.pumpAndSettle();
    }

    expect(find.text('名称'), findsOneWidget);
    await tapSection('基础概况与区位');
    expect(find.text('名称'), findsNothing);
    await tapSection('基础概况与区位');
    expect(find.text('名称'), findsOneWidget);

    expect(find.text('建筑面积'), findsOneWidget);
    await tapSection('房屋物理参数');
    expect(find.text('建筑面积'), findsNothing);
    await tapSection('房屋物理参数');
    expect(find.text('建筑面积'), findsOneWidget);

    expect(find.text('这个分区暂未开放录入'), findsNothing);
    expect(find.text('月租'), findsNothing);
    await tapSection('费用与租约条款');
    expect(find.text('月租'), findsOneWidget);
    expect(find.text('这个分区暂未开放录入'), findsNothing);
    await tapSection('费用与租约条款');
    expect(find.text('月租'), findsNothing);

    for (final title in ['室内配置与现场验房', '多媒体与主观决策']) {
      await tapSection(title);
      expect(find.text('这个分区暂未开放录入'), findsOneWidget);
      await tapSection(title);
      expect(find.text('这个分区暂未开放录入'), findsNothing);
    }
  });

  testWidgets('房源来源可以增删，保存后详情页只显示填写的来源', (tester) async {
    await pumpRoostApp(tester);
    await tester.tap(find.text('新建房源'));
    await tester.pumpAndSettle();

    Future<void> addSource() async {
      final button = find.text('添加来源');
      await tester.ensureVisible(button);
      await tester.pumpAndSettle();
      await tester.tap(button);
      await tester.pumpAndSettle();
    }

    Future<void> enterSourceField(int index, String label, String value) async {
      final finder = find.widgetWithText(TextFormField, label).at(index);
      await tester.ensureVisible(finder);
      await tester.pumpAndSettle();
      await tester.enterText(finder, value);
      await tester.pump();
    }

    await addSource();
    expect(find.byTooltip('删除来源'), findsOneWidget);
    expect(find.text('已填 0/5'), findsOneWidget);
    await enterSourceField(0, '平台', '贝壳');
    expect(find.text('已填 1/5'), findsOneWidget);

    await tester.ensureVisible(find.byTooltip('删除来源'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('删除来源'));
    await tester.pumpAndSettle();
    expect(find.byTooltip('删除来源'), findsNothing);
    expect(find.text('已填 0/5'), findsOneWidget);

    await addSource();
    await addSource();
    expect(find.byTooltip('删除来源'), findsNWidgets(2));
    await enterSourceField(0, '平台', '贝壳');
    await enterSourceField(0, '链接或备注', 'https://ke.com/1');
    await enterSourceField(1, '平台', '豆瓣');
    await enterSourceField(1, '链接或备注', '小组帖');

    await tester.ensureVisible(find.byTooltip('删除来源').last);
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('删除来源').last);
    await tester.pumpAndSettle();
    expect(find.byTooltip('删除来源'), findsOneWidget);

    await enterField(tester, '名称', '来源测试');
    await tester.tap(find.text('保存'));
    await tester.pumpAndSettle();

    expect(find.text('房源详情'), findsOneWidget);
    expect(find.text('贝壳'), findsOneWidget);
    expect(find.text('https://ke.com/1'), findsOneWidget);
    expect(find.text('豆瓣'), findsNothing);
    expect(find.text('小组帖'), findsNothing);
  });

  testWidgets('枚举和布尔字段的选项与 spec 一致', (tester) async {
    await pumpRoostApp(tester);
    await tester.tap(find.text('新建房源'));
    await tester.pumpAndSettle();

    final expectedOptions = <String, List<String>>{
      '出租类型': ['整租', '合租', '开间'],
      '房东类型': ['个人房东', '二房东', '中介', '公寓品牌'],
      '看房状态': ['待看', '已看', '考虑中', '已淘汰', '已签约'],
      '是否有电梯': ['是', '否'],
      '主采光朝向': ['东', '南', '西', '北', '东南', '东北', '西南', '西北'],
      '装修程度': ['毛坯', '简装', '精装'],
      '阳台': ['无', '封闭', '开放'],
      '厨房': ['独立', '开放式', '共用', '无'],
      '卫生间类型': ['独立', '共用', '无'],
      '干湿分离': ['是', '否'],
    };

    for (final entry in expectedOptions.entries) {
      final dropdown = dropdownField(entry.key);
      await tester.ensureVisible(dropdown);
      await tester.pumpAndSettle();
      await tester.tap(dropdown);
      await tester.pumpAndSettle();
      for (final option in entry.value) {
        expect(
          find.text(option),
          findsWidgets,
          reason: '${entry.key} 应该有选项 $option',
        );
      }
      // 选第一项收起菜单，再检查下一个字段。
      await tester.tap(find.text(entry.value.first).last);
      await tester.pumpAndSettle();
    }
  });

  testWidgets('详情页右上角编辑回到表单，保存后详情和列表更新', (tester) async {
    final app = await pumpRoostApp(tester);
    await tester.runAsync(
      () => ListingRepository(app.database).saveListing(
        ListingDraft(
          name: '旧名字',
          rentalType: RentalType.whole,
          buildingArea: 60,
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('旧名字'));
    await tester.pumpAndSettle();
    expect(find.text('房源详情'), findsOneWidget);

    await tester.tap(find.text('编辑'));
    await tester.pumpAndSettle();
    expect(find.text('编辑房源'), findsOneWidget);
    expect(find.text('已填 2/5'), findsOneWidget);

    final nameWidget = tester.widget<TextFormField>(textField('名称'));
    expect(nameWidget.controller?.text, '旧名字');
    final areaWidget = tester.widget<TextFormField>(textField('建筑面积'));
    expect(areaWidget.controller?.text, '60');

    await enterField(tester, '名称', '新名字');
    await enterField(tester, '建筑面积', '66');
    await tester.tap(find.text('保存'));
    await tester.pumpAndSettle();

    expect(find.text('房源详情'), findsOneWidget);
    expect(find.text('新名字'), findsOneWidget);
    expect(find.text('旧名字'), findsNothing);
    expect(find.text('66 平方米'), findsOneWidget);
    expect(find.text('整租'), findsOneWidget);

    await tester.tap(find.byTooltip('返回'));
    await tester.pumpAndSettle();
    expect(find.text('新名字'), findsOneWidget);
    expect(find.text('旧名字'), findsNothing);
    expect(find.text('建筑面积 66 平方米'), findsOneWidget);
  });

  testWidgets('除名称外的字段可以清空，数字格式不对时不能保存', (tester) async {
    await pumpRoostApp(tester);
    await tester.tap(find.text('新建房源'));
    await tester.pumpAndSettle();

    await selectOption(tester, '出租类型', '整租');
    expect(find.text('整租'), findsOneWidget);
    expect(find.text('已填 1/5'), findsOneWidget);
    await tester.tap(find.byTooltip('清空'));
    await tester.pumpAndSettle();
    expect(find.text('整租'), findsNothing);
    expect(find.text('已填 0/5'), findsOneWidget);

    await enterField(tester, '名称', '数字校验');
    await enterField(tester, '建筑面积', 'abc');
    await tester.tap(find.text('保存'));
    await tester.pumpAndSettle();
    expect(find.text('请输入数字'), findsOneWidget);
    expect(find.text('新建房源'), findsOneWidget);

    await enterField(tester, '室', '两');
    await tester.tap(find.text('保存'));
    await tester.pumpAndSettle();
    expect(find.text('请输入整数'), findsOneWidget);

    await enterField(tester, '建筑面积', '80.5');
    await enterField(tester, '室', '2');
    await tester.tap(find.text('保存'));
    await tester.pumpAndSettle();
    expect(find.text('房源详情'), findsOneWidget);
    expect(find.text('80.5 平方米'), findsOneWidget);
    expect(find.text('2'), findsOneWidget);
  });
}
