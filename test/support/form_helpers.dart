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
