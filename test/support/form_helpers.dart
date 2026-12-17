import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Finder textField(String label) => find.widgetWithText(TextFormField, label);

/// 语义树里标签包含 [label] 的文本输入框。
///
/// 断言某个字段不能编辑时用它，不要按控件类型去找输入框。
SemanticsFinder textFieldSemantics(String label) => find.semantics.byPredicate(
  (node) =>
      node.label.contains(label) &&
      node.getSemanticsData().flagsCollection.isTextField,
);

Finder dropdownField(String label) => find.ancestor(
  of: find.text(label),
  matching: find.byType(DropdownButtonFormField<Object>),
);

/// 控件已经完整在屏幕内时不滚动，否则滚动到可见。
///
/// 表单里的控件在可滚动的页面里，要先滚到可见才能输入。列表页顶部的搜索、排序
/// 控件在 tab 的横向 PageView 里，`ensureVisible` 会把整个 tab 滚到另一页去。
Future<void> ensureVisibleIfNeeded(WidgetTester tester, Finder finder) async {
  final rect = tester.getRect(finder);
  final size = tester.view.physicalSize / tester.view.devicePixelRatio;
  final onScreen =
      rect.left >= 0 &&
      rect.top >= 0 &&
      rect.right <= size.width &&
      rect.bottom <= size.height;
  if (!onScreen) {
    await tester.ensureVisible(finder);
  }
}

Future<void> enterField(WidgetTester tester, String label, String value) async {
  final finder = textField(label);
  await ensureVisibleIfNeeded(tester, finder);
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
  await ensureVisibleIfNeeded(tester, finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
  await tester.tap(find.text(option).last);
  await tester.pumpAndSettle();
}
