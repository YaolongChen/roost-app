import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';
import 'package:roost/app.dart';
import 'package:roost/data/backup/backup_platform.dart';
import 'package:roost/data/database/app_database.dart';
import 'package:roost/data/location/location_service.dart';
import 'package:roost/data/media/media_file_store.dart';
import 'package:roost/data/media/media_source.dart';
import 'package:roost/data/media/video_thumbnailer.dart';
import 'package:roost/data/repositories/listing_repository.dart';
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
///
/// widget 测试跑在 fake async 里，直接 await 真实文件 I/O 会挂起：临时目录的创建和
/// 清理用 [WidgetTester.runAsync] 包住，等界面触发的文件操作用 [pumpUntil]。
/// 往库里预置数据要一次写库调用一次 [runDbWriteForTest]（[saveListingForTest]、
/// [createGroupForTest] 是它的薄包装）：同一个 [WidgetTester.runAsync] 里连续写两次库，
/// 会卡在第二次写库。
///
/// 需要用到定位或天地图回填的用例，通过 [locationService]、[httpClient] 与
/// [tiandituKey] 把两个平台边缘换成假实现；不传时用应用默认实现。
/// 需要导入媒体的用例，通过 [mediaSource] 与 [videoThumbnailer] 把相机/相册
/// 和视频缩略图这两个平台边缘换成假实现。
///
/// 中文界面下 `tester.pageBack()` 找不到返回按钮：它先按英文 tooltip `Back` 找，
/// 找不到再找 Cupertino 的返回按钮，而中文的返回按钮 tooltip 是「返回」；点返回用
/// `find.byTooltip('返回')`。
Future<RoostTestApp> pumpRoostApp(
  WidgetTester tester, {
  LocationService? locationService,
  http.Client? httpClient,
  String? tiandituKey,
  MediaSource? mediaSource,
  VideoThumbnailer? videoThumbnailer,
  BackupFilePicker? backupFilePicker,
  BackupTempFileWriter? backupTempFileWriter,
  BackupSharer? backupSharer,
}) async {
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
        if (locationService != null)
          locationServiceProvider.overrideWithValue(locationService),
        if (httpClient != null)
          tiandituHttpClientProvider.overrideWithValue(httpClient),
        if (tiandituKey != null)
          tiandituKeyProvider.overrideWithValue(tiandituKey),
        if (mediaSource != null)
          mediaSourceProvider.overrideWithValue(mediaSource),
        if (videoThumbnailer != null)
          videoThumbnailerProvider.overrideWithValue(videoThumbnailer),
        if (backupFilePicker != null)
          backupFilePickerProvider.overrideWithValue(backupFilePicker),
        if (backupTempFileWriter != null)
          backupTempFileWriterProvider.overrideWithValue(backupTempFileWriter),
        if (backupSharer != null)
          backupSharerProvider.overrideWithValue(backupSharer),
      ],
      child: TranslationProvider(child: const RoostApp()),
    ),
  );
  await tester.pumpAndSettle();

  return RoostTestApp(database: database, mediaDirectory: mediaDirectory);
}

/// 给一个更高的测试视口：列表、筛选栏和多个房源同屏的用例用它。
void useTallView(WidgetTester tester) {
  tester.view.physicalSize = const Size(800, 1600);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

/// 在界面测试里执行一次写库：包一层 [WidgetTester.runAsync] 再 pump，返回写入结果。
///
/// 每次只做一次写库操作；需要连续写多条数据时逐次调用本函数（或它的包装）。
/// 同一个 [WidgetTester.runAsync] 里连续写两次库，会卡在第二次写库。
Future<T?> runDbWriteForTest<T>(
  WidgetTester tester,
  Future<T> Function() write,
) async {
  final result = await tester.runAsync(write);
  await tester.pump();
  return result;
}

/// 在界面测试里预置一条房源。
Future<int> saveListingForTest(
  WidgetTester tester,
  ListingRepository repository,
  ListingDraft draft,
) async {
  return (await runDbWriteForTest(
    tester,
    () => repository.saveListing(draft),
  ))!;
}

/// 在界面测试里预置一个分组。
Future<int> createGroupForTest(
  WidgetTester tester,
  ListingRepository repository,
  String name,
) async {
  return (await runDbWriteForTest(tester, () => repository.createGroup(name)))!;
}

/// 等到 [done] 成立：界面里的文件操作是真实 I/O，widget 测试的 fake async 里等不到它，
/// 要交替给真实事件循环一点时间、再 pump 冲掉 fake async 里的回调。
Future<void> pumpUntil(WidgetTester tester, bool Function() done) async {
  for (var i = 0; i < 100 && !done(); i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 20)),
    );
    await tester.pump();
  }
  await tester.pumpAndSettle();
}
