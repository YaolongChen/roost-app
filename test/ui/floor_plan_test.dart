import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:roost/data/media/media_source.dart';
import 'package:roost/data/repositories/listing_repository.dart';
import 'package:roost/domain/listing_enums.dart';

import '../support/fake_media_source.dart';
import '../support/form_helpers.dart';
import '../support/media_fixtures.dart';
import '../support/roost_app_harness.dart';

File _sandboxFile(RoostTestApp app, String relativePath) {
  return File(p.joinAll([app.mediaDirectory.path, ...relativePath.split('/')]));
}

Directory _pickDirectory() {
  final directory = Directory.systemTemp.createTempSync(
    'roost_floor_plan_pick_test',
  );
  addTearDown(() {
    if (directory.existsSync()) {
      directory.deleteSync(recursive: true);
    }
  });
  return directory;
}

File _pickedFile(Directory directory, String name, List<int> bytes) {
  return File(p.join(directory.path, name))..writeAsBytesSync(bytes);
}

/// 沙盒 media 目录里现有的文件；目录还没建时是空的。
List<File> _mediaFiles(RoostTestApp app) {
  final directory = Directory(p.join(app.mediaDirectory.path, 'media'));
  if (!directory.existsSync()) {
    return const [];
  }
  return directory.listSync().whereType<File>().toList();
}

Future<void> _openMediaSection(WidgetTester tester) async {
  final title = find.text('多媒体与主观决策');
  await tester.ensureVisible(title);
  await tester.pumpAndSettle();
  await tester.tap(title);
  await tester.pumpAndSettle();
}

Future<void> _tapVisible(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

/// 在白板画布上从 [from] 拖到 [to]；两点都是画布左上角起的偏移。
Future<void> _dragOnCanvas(
  WidgetTester tester, {
  required Offset from,
  required Offset to,
}) async {
  final rect = tester.getRect(find.bySemanticsLabel('户型草图画布'));
  await tester.dragFrom(rect.topLeft + from, to - from);
  await tester.pump();
}

/// 点一个导入草图的动作，等到表单里出现指定数量的草图卡片。
///
/// 导入期间表单显示转圈进度，动画不会停，所以点完不能 pumpAndSettle。
Future<void> _importSketches(
  WidgetTester tester,
  String action, {
  required int sketches,
}) async {
  final finder = find.text(action);
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pump();
  await pumpUntil(
    tester,
    () => find.byTooltip('删除户型草图').evaluate().length == sketches,
  );
  expect(find.byTooltip('删除户型草图'), findsNWidgets(sketches));
}

/// 打开白板并画一笔。
Future<void> _openSketchPage(WidgetTester tester) async {
  await _tapVisible(tester, find.text('手绘草图'));
  await tester.pumpAndSettle();
  expect(find.text('手绘户型草图'), findsOneWidget);
}

/// 读出 PNG 里有没有深色像素：画过线的草图存出来不是一张白纸。
Future<bool> _hasDarkPixel(WidgetTester tester, Uint8List pngBytes) async {
  final data = await tester.runAsync(() async {
    final codec = await ui.instantiateImageCodec(pngBytes);
    final frame = await codec.getNextFrame();
    final bytes = await frame.image.toByteData();
    frame.image.dispose();
    return bytes;
  });
  final pixels = data!.buffer.asUint8List();
  for (var i = 0; i + 3 < pixels.length; i += 4) {
    if (pixels[i] < 128 && pixels[i + 1] < 128 && pixels[i + 2] < 128) {
      return true;
    }
  }
  return false;
}

void main() {
  testWidgets('白板上手绘一笔并保存，草图出现在详情页，PNG 写进沙盒', (tester) async {
    final app = await pumpRoostApp(tester);
    final repository = ListingRepository(app.database);

    await tester.tap(find.text('新建房源'));
    await tester.pumpAndSettle();
    await enterField(tester, '名称', '手绘户型');
    await _openMediaSection(tester);
    await _openSketchPage(tester);

    await _dragOnCanvas(
      tester,
      from: const Offset(40, 40),
      to: const Offset(240, 160),
    );

    await tester.tap(find.text('保存'));
    await tester.pump();
    await pumpUntil(tester, () => find.text('手绘户型草图').evaluate().isEmpty);

    // 回到表单：草图已经进了这份草稿。
    expect(find.byTooltip('删除户型草图'), findsOneWidget);

    await tester.tap(find.text('保存'));
    await tester.pump();
    await pumpUntil(tester, () => find.text('房源详情').evaluate().isNotEmpty);

    expect(find.text('户型草图（1）'), findsOneWidget);

    final listings = (await tester.runAsync(
      () => app.database.select(app.database.listings).get(),
    ))!;
    final detail = (await tester.runAsync<ListingDetail?>(
      () => repository.getListing(listings.single.id),
    ))!;
    final media = detail.media.single;
    expect(media.kind, MediaKind.floorPlan);
    expect(media.thumbnailRelativePath, isNull);
    expect(p.isAbsolute(media.relativePath), isFalse);
    expect(media.relativePath, startsWith('media/'));
    expect(media.relativePath, endsWith('.png'));

    final file = _sandboxFile(app, media.relativePath);
    final bytes = file.readAsBytesSync();
    expect(bytes.sublist(0, 4), [137, 80, 78, 71]);
    expect(await _hasDarkPixel(tester, bytes), isTrue);
  });

  testWidgets('白板上的清空、撤销和重做都按整份内容来回退', (tester) async {
    final app = await pumpRoostApp(tester);

    await tester.tap(find.text('新建房源'));
    await tester.pumpAndSettle();
    await enterField(tester, '名称', '撤销重做');
    await _openMediaSection(tester);
    await _openSketchPage(tester);
    await _dragOnCanvas(
      tester,
      from: const Offset(40, 40),
      to: const Offset(240, 160),
    );

    // 清空之后草图是空的：空白草图存不下来，还留在白板页。
    await tester.tap(find.byTooltip('清空'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('保存'));
    await tester.pumpAndSettle();
    expect(find.text('手绘户型草图'), findsOneWidget);

    // 撤销把清空退掉；重做又把它拿回来，草图再次变成空的。
    await tester.tap(find.byTooltip('撤销'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('重做'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('保存'));
    await tester.pumpAndSettle();
    expect(find.text('手绘户型草图'), findsOneWidget);

    // 再撤销一次，内容回来了：这次保存能存下来。
    await tester.tap(find.byTooltip('撤销'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('保存'));
    await tester.pump();
    await pumpUntil(tester, () => find.text('手绘户型草图').evaluate().isEmpty);

    expect(find.byTooltip('删除户型草图'), findsOneWidget);
    expect(_mediaFiles(app), hasLength(1));
  });

  testWidgets('白板上插入尺寸文字：空白文字不能确认，填好后点一下画布放置', (tester) async {
    final app = await pumpRoostApp(tester);

    await tester.tap(find.text('新建房源'));
    await tester.pumpAndSettle();
    await enterField(tester, '名称', '带尺寸的草图');
    await _openMediaSection(tester);
    await _openSketchPage(tester);

    await tester.tap(find.text('插入尺寸文字'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('确定'));
    await tester.pumpAndSettle();
    expect(find.text('请填写尺寸文字'), findsOneWidget);

    await enterField(tester, '尺寸文字', '3.6m');
    await tester.tap(find.text('确定'));
    await tester.pumpAndSettle();
    expect(find.text('点一下画布放置文字'), findsOneWidget);

    final rect = tester.getRect(find.bySemanticsLabel('户型草图画布'));
    await tester.tapAt(rect.topLeft + const Offset(120, 90));
    await tester.pumpAndSettle();
    expect(find.text('点一下画布放置文字'), findsNothing);

    await tester.tap(find.text('保存'));
    await tester.pump();
    await pumpUntil(tester, () => find.text('手绘户型草图').evaluate().isEmpty);

    expect(find.byTooltip('删除户型草图'), findsOneWidget);
    final files = _mediaFiles(app);
    expect(files, hasLength(1));
    // 存下来的图里有文字：不是一张白纸。
    expect(await _hasDarkPixel(tester, files.single.readAsBytesSync()), isTrue);
  });

  testWidgets('白板上选橡皮拖过画好的线，存下来的图里那段线被擦掉了', (tester) async {
    final app = await pumpRoostApp(tester);

    await tester.tap(find.text('新建房源'));
    await tester.pumpAndSettle();
    await enterField(tester, '名称', '擦过的草图');
    await _openMediaSection(tester);
    await _openSketchPage(tester);

    // 先用画笔画一条线，再用橡皮沿同一条线拖回去。
    await _dragOnCanvas(
      tester,
      from: const Offset(40, 40),
      to: const Offset(240, 160),
    );
    await tester.tap(find.text('橡皮'));
    await tester.pumpAndSettle();
    await _dragOnCanvas(
      tester,
      from: const Offset(40, 40),
      to: const Offset(240, 160),
    );

    await tester.tap(find.text('保存'));
    await tester.pump();
    await pumpUntil(tester, () => find.text('手绘户型草图').evaluate().isEmpty);

    final files = _mediaFiles(app);
    expect(files, hasLength(1));
    // 整条线都被擦掉：存下来的图里没有深色像素。
    expect(
      await _hasDarkPixel(tester, files.single.readAsBytesSync()),
      isFalse,
    );
  });

  testWidgets('拍摄草图和从相册导入草图，一个房源能存多张，文件原样复制进沙盒', (tester) async {
    final picked = _pickDirectory();
    final cameraFile = _pickedFile(picked, 'camera.png', photoPngBytes);
    final galleryFile = _pickedFile(picked, 'gallery.png', photoPngBytes);
    final mediaSource = FakeMediaSource(
      floorPlans: {
        MediaOrigin.camera: [
          PickedMediaFile(path: cameraFile.path, kind: MediaKind.floorPlan),
        ],
        MediaOrigin.gallery: [
          PickedMediaFile(path: galleryFile.path, kind: MediaKind.floorPlan),
        ],
      },
    );
    final app = await pumpRoostApp(tester, mediaSource: mediaSource);
    final repository = ListingRepository(app.database);

    await tester.tap(find.text('新建房源'));
    await tester.pumpAndSettle();
    await enterField(tester, '名称', '两张草图');
    await _openMediaSection(tester);

    await _importSketches(tester, '拍摄草图', sketches: 1);
    await _importSketches(tester, '从相册导入草图', sketches: 2);

    expect(mediaSource.floorPlanOrigins, [
      MediaOrigin.camera,
      MediaOrigin.gallery,
    ]);
    // 草图不能当封面：卡片上没有封面操作。
    expect(find.text('设为封面'), findsNothing);

    await tester.tap(find.text('保存'));
    await tester.pump();
    await pumpUntil(tester, () => find.text('房源详情').evaluate().isNotEmpty);

    expect(find.text('户型草图（2）'), findsOneWidget);

    final listings = (await tester.runAsync(
      () => app.database.select(app.database.listings).get(),
    ))!;
    final detail = (await tester.runAsync<ListingDetail?>(
      () => repository.getListing(listings.single.id),
    ))!;
    expect(detail.media.map((item) => item.kind), [
      MediaKind.floorPlan,
      MediaKind.floorPlan,
    ]);
    for (final item in detail.media) {
      expect(item.thumbnailRelativePath, isNull);
      expect(item.isCover, isFalse);
      expect(item.relativePath, startsWith('media/'));
      expect(
        _sandboxFile(app, item.relativePath).readAsBytesSync(),
        photoPngBytes,
      );
    }
    // 是复制而不是移动：相册里的原文件还在。
    expect(cameraFile.existsSync(), isTrue);
    expect(galleryFile.existsSync(), isTrue);
  });

  testWidgets('详情页删除草图后，数据库记录和沙盒里的文件都被清掉', (tester) async {
    final app = await pumpRoostApp(tester);
    final repository = ListingRepository(app.database);
    final first = _sandboxFile(app, 'media/1/plan-a.png')
      ..createSync(recursive: true)
      ..writeAsBytesSync(photoPngBytes);
    final second = _sandboxFile(app, 'media/1/plan-b.png')
      ..createSync(recursive: true)
      ..writeAsBytesSync(photoPngBytes);

    final id = await saveListingForTest(
      tester,
      repository,
      ListingDraft(
        name: '删一张草图',
        media: [
          MediaDraft(
            kind: MediaKind.floorPlan,
            relativePath: 'media/1/plan-a.png',
          ),
          MediaDraft(
            kind: MediaKind.floorPlan,
            relativePath: 'media/1/plan-b.png',
          ),
        ],
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('删一张草图'));
    await tester.pumpAndSettle();
    expect(find.text('户型草图（2）'), findsOneWidget);

    await _tapVisible(tester, find.byTooltip('删除户型草图').first);
    expect(find.text('删除户型草图'), findsOneWidget);
    await tester.tap(find.text('删除'));
    await tester.pump();
    await pumpUntil(
      tester,
      () => !first.existsSync() && find.text('户型草图（1）').evaluate().isNotEmpty,
    );

    expect(first.existsSync(), isFalse);
    expect(second.existsSync(), isTrue);
    final detail = (await tester.runAsync<ListingDetail?>(
      () => repository.getListing(id),
    ))!;
    expect(detail.media.single.relativePath, 'media/1/plan-b.png');
  });

  testWidgets('白板没保存就返回不留文件；表单里移除新画的草图或放弃表单，文件都会被清掉', (tester) async {
    final app = await pumpRoostApp(tester);

    await tester.tap(find.text('新建房源'));
    await tester.pumpAndSettle();
    await enterField(tester, '名称', '不保存草图');
    await _openMediaSection(tester);

    // 白板上画了但没保存就返回：沙盒里不留文件。
    await _openSketchPage(tester);
    await _dragOnCanvas(
      tester,
      from: const Offset(40, 40),
      to: const Offset(240, 160),
    );
    await tester.tap(find.byTooltip('返回'));
    await tester.pumpAndSettle();
    expect(find.text('手绘户型草图'), findsNothing);
    expect(_mediaFiles(app), isEmpty);

    // 画一张存下来，再在表单里移除：文件立刻清掉。
    await _openSketchPage(tester);
    await _dragOnCanvas(
      tester,
      from: const Offset(40, 40),
      to: const Offset(240, 160),
    );
    await tester.tap(find.text('保存'));
    await tester.pump();
    await pumpUntil(tester, () => find.text('手绘户型草图').evaluate().isEmpty);
    final first = _mediaFiles(app);
    expect(first, hasLength(1));

    await _tapVisible(tester, find.byTooltip('删除户型草图'));
    await pumpUntil(tester, () => !first.single.existsSync());
    expect(find.byTooltip('删除户型草图'), findsNothing);
    expect(_mediaFiles(app), isEmpty);

    // 再画一张，然后不保存表单直接返回：文件清掉，数据库里也没有这条房源。
    await _openSketchPage(tester);
    await _dragOnCanvas(
      tester,
      from: const Offset(60, 60),
      to: const Offset(200, 120),
    );
    await tester.tap(find.text('保存'));
    await tester.pump();
    await pumpUntil(tester, () => find.text('手绘户型草图').evaluate().isEmpty);
    final second = _mediaFiles(app);
    expect(second, hasLength(1));

    await tester.tap(find.byTooltip('返回'));
    await tester.pumpAndSettle();
    await pumpUntil(tester, () => !second.single.existsSync());
    final listings = (await tester.runAsync(
      () => app.database.select(app.database.listings).get(),
    ))!;
    expect(listings, isEmpty);
  });
}
