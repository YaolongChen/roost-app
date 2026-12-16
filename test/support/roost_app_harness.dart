import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:roost/app.dart';
import 'package:roost/data/database/app_database.dart';
import 'package:roost/data/media/media_file_store.dart';
import 'package:roost/i18n/strings.g.dart';
import 'package:roost/providers.dart';

/// 一次测试里的应用：内存数据库，媒体文件放在临时目录。
///
/// 媒体文件用的是真实的 `MediaFileStore`，只是基准目录换成了临时目录。
class RoostTestApp {
  const RoostTestApp({required this.database, required this.mediaDirectory});

  final AppDatabase database;
  final Directory mediaDirectory;
}

/// 启动真实的应用：真实仓储加内存数据库，界面缝的测试都从这里进。
///
/// 用例结束时先卸载应用、再关库。顺序不能反：监听数据库的流在最后一个监听者
/// 取消时会排一个零时长定时器，widget 树不先卸载的话，测试会报
/// "A Timer is still pending"，随后卡在收尾里关不掉库。
Future<RoostTestApp> pumpRoostApp(WidgetTester tester) async {
  final database = AppDatabase(NativeDatabase.memory());
  final mediaDirectory = (await tester.runAsync(
    () => Directory.systemTemp.createTemp('roost_media'),
  ))!;

  addTearDown(() async {
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpAndSettle();
    await database.close();
    await tester.runAsync(() => mediaDirectory.delete(recursive: true));
  });

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        appDatabaseProvider.overrideWithValue(database),
        mediaFileStoreProvider.overrideWithValue(
          MediaFileStore(() async => mediaDirectory),
        ),
      ],
      child: TranslationProvider(child: const RoostApp()),
    ),
  );
  await tester.pumpAndSettle();

  return RoostTestApp(database: database, mediaDirectory: mediaDirectory);
}
