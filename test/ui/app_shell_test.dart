import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:roost/ui/settings_page.dart';

import '../support/roost_app_harness.dart';

void main() {
  testWidgets('启动后底部有房源和设置两个 tab，房源页有房源列表和分组列表两个子 tab', (
    tester,
  ) async {
    await pumpRoostApp(tester);

    final navigationBar = find.byType(NavigationBar);
    expect(
      find.descendant(of: navigationBar, matching: find.text('房源')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: navigationBar, matching: find.text('设置')),
      findsOneWidget,
    );

    final tabBar = find.byType(TabBar);
    expect(
      find.descendant(of: tabBar, matching: find.text('房源列表')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: tabBar, matching: find.text('分组列表')),
      findsOneWidget,
    );
  });

  testWidgets('没有房源时房源列表显示空状态，切到分组列表显示没有分组', (tester) async {
    await pumpRoostApp(tester);

    expect(find.text('还没有房源'), findsOneWidget);

    await tester.tap(find.text('分组列表'));
    await tester.pumpAndSettle();

    expect(find.text('还没有分组'), findsOneWidget);
  });

  testWidgets('切到设置 tab 显示设置页', (tester) async {
    await pumpRoostApp(tester);

    final navigationBar = find.byType(NavigationBar);
    await tester.tap(
      find.descendant(of: navigationBar, matching: find.text('设置')),
    );
    await tester.pumpAndSettle();

    expect(find.byType(SettingsPage), findsOneWidget);
  });
}
