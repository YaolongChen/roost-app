import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:roost/app.dart';
import 'package:roost/data/database/app_database.dart';
import 'package:roost/i18n/strings.g.dart';
import 'package:roost/providers.dart';

/// 启动真实的应用：真实仓储加内存数据库，界面缝的测试都从这里进。
///
/// 用例结束时先卸载应用、再关库。顺序不能反：监听数据库的流在最后一个监听者
/// 取消时会排一个零时长定时器，widget 树不先卸载的话，测试会报
/// "A Timer is still pending"，随后卡在收尾里关不掉库。
Future<AppDatabase> pumpRoostApp(WidgetTester tester) async {
  final database = AppDatabase(NativeDatabase.memory());

  addTearDown(() async {
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpAndSettle();
    await database.close();
  });

  await tester.pumpWidget(
    ProviderScope(
      overrides: [appDatabaseProvider.overrideWithValue(database)],
      child: TranslationProvider(child: const RoostApp()),
    ),
  );
  await tester.pumpAndSettle();

  return database;
}
