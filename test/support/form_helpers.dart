import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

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
