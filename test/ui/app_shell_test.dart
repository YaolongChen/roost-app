import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:roost/app.dart';
import 'package:roost/data/database/app_database.dart';
import 'package:roost/i18n/strings.g.dart';
import 'package:roost/providers.dart';
import 'package:roost/ui/settings_page.dart';

void main() {
  late AppDatabase database;

  setUp(() {
    database = AppDatabase(NativeDatabase.memory());
  });

  tearDown(() async {
    await database.close();
  });

  /// 启动真实的应用：真实仓储加内存数据库。
  Future<void> pumpApp(WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(database)],
        child: TranslationProvider(child: const RoostApp()),
      ),
    );
    await tester.pumpAndSettle();
  }

  /// 每个用例结束前先卸掉应用，让监听数据库的流先收尾。
  Future<void> unmountApp(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpAndSettle();
  }

  testWidgets('启动后底部有房源和设置两个 tab，房源页有房源列表和分组列表两个子 tab', (
    tester,
  ) async {
    await pumpApp(tester);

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

    await unmountApp(tester);
  });

  testWidgets('没有房源时房源列表显示空状态，切到分组列表显示没有分组', (tester) async {
    await pumpApp(tester);

    expect(find.text('还没有房源'), findsOneWidget);

    await tester.tap(find.text('分组列表'));
    await tester.pumpAndSettle();

    expect(find.text('还没有分组'), findsOneWidget);

    await unmountApp(tester);
  });

  testWidgets('切到设置 tab 显示设置页', (tester) async {
    await pumpApp(tester);

    final navigationBar = find.byType(NavigationBar);
    await tester.tap(
      find.descendant(of: navigationBar, matching: find.text('设置')),
    );
    await tester.pumpAndSettle();

    expect(find.byType(SettingsPage), findsOneWidget);

    await unmountApp(tester);
  });
}
