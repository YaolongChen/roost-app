import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
import 'package:roost/data/media/media_source.dart';
import 'package:roost/data/repositories/listing_repository.dart';
import 'package:roost/domain/listing_enums.dart';

import '../support/fake_media_source.dart';
import '../support/fake_video_thumbnailer.dart';
import '../support/form_helpers.dart';
import '../support/media_fixtures.dart';
import '../support/roost_app_harness.dart';

Directory _pickDirectory() {
  final directory = Directory.systemTemp.createTempSync(
    'roost_media_pick_test',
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

/// 点一个导入动作，等到表单里出现指定数量的照片和视频卡片。
Future<void> _importMedia(
  WidgetTester tester,
  String action, {
  required int photos,
  required int videos,
}) async {
  final finder = find.text(action);
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pump();
  await pumpUntil(
    tester,
    () =>
        find.text('照片').evaluate().length == photos &&
        find.text('视频').evaluate().length == videos,
  );
  expect(find.text('照片'), findsNWidgets(photos));
  expect(find.text('视频'), findsNWidgets(videos));
}

File _sandboxFile(RoostTestApp app, String relativePath) {
  return File(p.joinAll([app.mediaDirectory.path, ...relativePath.split('/')]));
}

Future<ListingDetail> _savedDetail(
  WidgetTester tester,
  RoostTestApp app,
  ListingRepository repository,
) async {
  final listings = (await tester.runAsync(
    () => app.database.select(app.database.listings).get(),
  ))!;
  final id = listings.single.id;
  return (await tester.runAsync<ListingDetail?>(
    () => repository.getListing(id),
  ))!;
}

void main() {
  testWidgets('界面缝：从相册导入照片，保存后详情页出现，文件复制进沙盒', (tester) async {
    final picked = _pickDirectory();
    final sourceFile = _pickedFile(picked, 'living.png', photoPngBytes);
    final mediaSource = FakeMediaSource(
      photos: {
        MediaOrigin.gallery: [
          PickedMediaFile(path: sourceFile.path, kind: MediaKind.photo),
        ],
      },
    );
    final app = await pumpRoostApp(tester, mediaSource: mediaSource);
    final repository = ListingRepository(app.database);

    await tester.tap(find.text('新建房源'));
    await tester.pumpAndSettle();
    await enterField(tester, '名称', '带照片的房源');
    await _openMediaSection(tester);
    await _importMedia(tester, '从相册导入照片', photos: 1, videos: 0);

    expect(mediaSource.photoOrigins, [MediaOrigin.gallery]);
    expect(find.text('设为封面'), findsOneWidget);
    expect(find.text('已填 2/5'), findsOneWidget);

    await tester.tap(find.text('保存'));
    await tester.pumpAndSettle();

    expect(find.text('房源详情'), findsOneWidget);
    expect(find.text('未打标签（1）'), findsOneWidget);
    expect(find.text('照片'), findsOneWidget);

    final detail = await _savedDetail(tester, app, repository);
    final media = detail.media.single;
    expect(media.kind, MediaKind.photo);
    expect(p.isAbsolute(media.relativePath), isFalse);
    expect(media.relativePath, startsWith('media/'));
    expect(media.relativePath, endsWith('.png'));
    final copied = _sandboxFile(app, media.relativePath);
    expect(copied.existsSync(), isTrue);
    expect(copied.readAsBytesSync(), photoPngBytes);
    // 是复制而不是移动：相册里的原文件还在。
    expect(sourceFile.existsSync(), isTrue);
  });

  testWidgets('拍照、录像和从相册导入照片、视频，保存后详情页都能看到', (tester) async {
    final picked = _pickDirectory();
    final cameraPhoto = _pickedFile(picked, 'camera.png', photoPngBytes);
    final galleryPhoto = _pickedFile(picked, 'gallery.png', photoPngBytes);
    final cameraVideo = _pickedFile(picked, 'camera.mp4', [1, 2, 3, 4]);
    final galleryVideo = _pickedFile(picked, 'gallery.mp4', [5, 6, 7, 8, 9]);
    final mediaSource = FakeMediaSource(
      photos: {
        MediaOrigin.camera: [
          PickedMediaFile(path: cameraPhoto.path, kind: MediaKind.photo),
        ],
        MediaOrigin.gallery: [
          PickedMediaFile(path: galleryPhoto.path, kind: MediaKind.photo),
        ],
      },
      videos: {
        MediaOrigin.camera: [
          PickedMediaFile(path: cameraVideo.path, kind: MediaKind.video),
        ],
        MediaOrigin.gallery: [
          PickedMediaFile(path: galleryVideo.path, kind: MediaKind.video),
        ],
      },
    );
    final thumbnailer = FakeVideoThumbnailer();
    final app = await pumpRoostApp(
      tester,
      mediaSource: mediaSource,
      videoThumbnailer: thumbnailer,
    );
    final repository = ListingRepository(app.database);

    await tester.tap(find.text('新建房源'));
    await tester.pumpAndSettle();
    await enterField(tester, '名称', '现场记录');
    await _openMediaSection(tester);

    await _importMedia(tester, '拍照', photos: 1, videos: 0);
    await _importMedia(tester, '从相册导入照片', photos: 2, videos: 0);
    await _importMedia(tester, '拍摄视频', photos: 2, videos: 1);
    await _importMedia(tester, '从相册导入视频', photos: 2, videos: 2);

    expect(mediaSource.photoOrigins, [MediaOrigin.camera, MediaOrigin.gallery]);
    expect(mediaSource.videoOrigins, [MediaOrigin.camera, MediaOrigin.gallery]);
    expect(thumbnailer.calls, hasLength(2));

    await tester.tap(find.text('保存'));
    await tester.pumpAndSettle();

    expect(find.text('房源详情'), findsOneWidget);
    expect(find.text('未打标签（2）'), findsOneWidget);
    expect(find.text('视频（2）'), findsOneWidget);
    final detail = await _savedDetail(tester, app, repository);
    expect(detail.media.map((m) => m.kind), [
      MediaKind.photo,
      MediaKind.photo,
      MediaKind.video,
      MediaKind.video,
    ]);

    final videoBytes = [
      [1, 2, 3, 4],
      [5, 6, 7, 8, 9],
    ];
    var videoIndex = 0;
    for (final item in detail.media.where((m) => m.kind == MediaKind.video)) {
      final copy = _sandboxFile(app, item.relativePath);
      // 视频不压缩、不转码：逐字节一致。
      expect(copy.readAsBytesSync(), videoBytes[videoIndex]);
      expect(item.thumbnailRelativePath, isNotNull);
      final thumbnail = _sandboxFile(app, item.thumbnailRelativePath!);
      expect(thumbnail.existsSync(), isTrue);
      expect(thumbnail.readAsBytesSync(), thumbnailJpegBytes);
      final call = thumbnailer.calls[videoIndex];
      expect(call.videoPath, copy.path);
      expect(call.destinationPath, thumbnail.path);
      videoIndex += 1;
    }
    expect(videoIndex, 2);
  });

  testWidgets('照片可以多选空间标签，详情页按标签分组浏览', (tester) async {
    final picked = _pickDirectory();
    final first = _pickedFile(picked, 'first.png', photoPngBytes);
    final second = _pickedFile(picked, 'second.png', photoPngBytes);
    final mediaSource = FakeMediaSource(
      photos: {
        MediaOrigin.gallery: [
          PickedMediaFile(path: first.path, kind: MediaKind.photo),
          PickedMediaFile(path: second.path, kind: MediaKind.photo),
        ],
      },
    );
    final app = await pumpRoostApp(tester, mediaSource: mediaSource);
    final repository = ListingRepository(app.database);

    await tester.tap(find.text('新建房源'));
    await tester.pumpAndSettle();
    await enterField(tester, '名称', '户型照片');
    await _openMediaSection(tester);
    await _importMedia(tester, '从相册导入照片', photos: 2, videos: 0);

    // 每个照片卡片都有六个空间标签；先给第一张选「客厅」「阳台」，再给第二张选「客厅」。
    await _tapVisible(tester, find.widgetWithText(FilterChip, '客厅').at(0));
    await _tapVisible(tester, find.widgetWithText(FilterChip, '阳台').at(0));
    await _tapVisible(tester, find.widgetWithText(FilterChip, '客厅').at(1));

    await tester.tap(find.text('保存'));
    await tester.pumpAndSettle();

    expect(find.text('房源详情'), findsOneWidget);
    expect(find.text('客厅（2）'), findsOneWidget);
    expect(find.text('阳台（1）'), findsOneWidget);
    expect(find.text('未打标签（1）'), findsNothing);
    expect(find.textContaining('卧室（'), findsNothing);
    // 第一张照片同时属于客厅和阳台，所以详情页的客厅组 2 张、阳台组 1 张。
    expect(find.text('照片'), findsNWidgets(3));
    final livingRoomTop = tester.getTopLeft(find.text('客厅（2）')).dy;
    final balconyTop = tester.getTopLeft(find.text('阳台（1）')).dy;
    expect(livingRoomTop, lessThan(balconyTop));

    final detail = await _savedDetail(tester, app, repository);
    expect(detail.media[0].spaceTags, [SpaceTag.livingRoom, SpaceTag.balcony]);
    expect(detail.media[1].spaceTags, [SpaceTag.livingRoom]);

    // 编辑时多选标签都回填为选中。
    await tester.tap(find.text('编辑'));
    await tester.pumpAndSettle();
    await _openMediaSection(tester);
    final livingRoomChips = tester
        .widgetList<FilterChip>(find.widgetWithText(FilterChip, '客厅'))
        .toList();
    expect(livingRoomChips.map((chip) => chip.selected), [true, true]);
    final balconyChips = tester
        .widgetList<FilterChip>(find.widgetWithText(FilterChip, '阳台'))
        .toList();
    expect(balconyChips.map((chip) => chip.selected), [true, false]);
  });

  testWidgets('可以指定一张照片作为列表封面，视频不能当封面', (tester) async {
    final picked = _pickDirectory();
    final first = _pickedFile(picked, 'first.png', photoPngBytes);
    final second = _pickedFile(picked, 'second.png', photoPngBytes);
    final video = _pickedFile(picked, 'tour.mp4', [1, 2, 3, 4]);
    final mediaSource = FakeMediaSource(
      photos: {
        MediaOrigin.gallery: [
          PickedMediaFile(path: first.path, kind: MediaKind.photo),
          PickedMediaFile(path: second.path, kind: MediaKind.photo),
        ],
      },
      videos: {
        MediaOrigin.gallery: [
          PickedMediaFile(path: video.path, kind: MediaKind.video),
        ],
      },
    );
    final app = await pumpRoostApp(
      tester,
      mediaSource: mediaSource,
      videoThumbnailer: FakeVideoThumbnailer(),
    );
    final repository = ListingRepository(app.database);

    await tester.tap(find.text('新建房源'));
    await tester.pumpAndSettle();
    await enterField(tester, '名称', '封面测试');
    await _openMediaSection(tester);
    await _importMedia(tester, '从相册导入照片', photos: 2, videos: 0);
    await _importMedia(tester, '从相册导入视频', photos: 2, videos: 1);

    // 只有两张照片有「设为封面」，视频没有。
    expect(find.text('设为封面'), findsNWidgets(2));
    expect(find.text('封面'), findsNothing);

    await _tapVisible(tester, find.text('设为封面').first);
    expect(find.text('封面'), findsOneWidget);
    expect(find.text('取消封面'), findsOneWidget);
    expect(find.text('设为封面'), findsOneWidget);

    // 改选第二张照片当封面：还是只有一张封面，第一张恢复为「设为封面」。
    await _tapVisible(tester, find.text('设为封面'));
    expect(find.text('封面'), findsOneWidget);
    expect(find.text('取消封面'), findsOneWidget);
    expect(find.text('设为封面'), findsOneWidget);

    await tester.tap(find.text('保存'));
    await tester.pumpAndSettle();

    expect(find.text('房源详情'), findsOneWidget);
    expect(find.text('封面'), findsOneWidget);
    final detail = await _savedDetail(tester, app, repository);
    expect(detail.media.map((m) => m.isCover), [false, true, false]);

    // 编辑时封面状态回填。
    await tester.tap(find.text('编辑'));
    await tester.pumpAndSettle();
    await _openMediaSection(tester);
    expect(find.text('封面'), findsOneWidget);
    expect(find.text('取消封面'), findsOneWidget);
    expect(find.text('设为封面'), findsOneWidget);

    // 可以取消封面，留空也可以保存。
    await _tapVisible(tester, find.text('取消封面'));
    expect(find.text('封面'), findsNothing);
    expect(find.text('取消封面'), findsNothing);
    expect(find.text('设为封面'), findsNWidgets(2));
    await tester.tap(find.text('保存'));
    await tester.pumpAndSettle();
    final noCover = await _savedDetail(tester, app, repository);
    expect(noCover.media.any((m) => m.isCover), isFalse);
  });

  testWidgets('详情页删除媒体后数据库记录和沙盒文件都被清掉', (tester) async {
    final app = await pumpRoostApp(tester);
    final repository = ListingRepository(app.database);

    File sandboxFile(String relativePath) {
      final file = _sandboxFile(app, relativePath);
      file.createSync(recursive: true);
      return file;
    }

    final photo = sandboxFile('media/1/living.jpg');
    final video = sandboxFile('media/1/tour.mp4');
    final thumbnail = sandboxFile('media/1/tour_thumb.jpg');
    final otherPhoto = sandboxFile('media/2/other.jpg');

    final otherId = await saveListingForTest(
      tester,
      repository,
      ListingDraft(
        name: '别的房源',
        media: [
          MediaDraft(kind: MediaKind.photo, relativePath: 'media/2/other.jpg'),
        ],
      ),
    );
    final id = await saveListingForTest(
      tester,
      repository,
      ListingDraft(
        name: '带媒体的房源',
        media: [
          MediaDraft(
            kind: MediaKind.photo,
            relativePath: 'media/1/living.jpg',
            isCover: true,
            spaceTags: [SpaceTag.livingRoom],
          ),
          MediaDraft(
            kind: MediaKind.video,
            relativePath: 'media/1/tour.mp4',
            thumbnailRelativePath: 'media/1/tour_thumb.jpg',
          ),
        ],
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('带媒体的房源'));
    await tester.pumpAndSettle();
    expect(find.text('房源详情'), findsOneWidget);
    expect(find.text('客厅（1）'), findsOneWidget);
    expect(find.text('封面'), findsOneWidget);
    expect(find.text('视频（1）'), findsOneWidget);
    expect(find.text('视频'), findsOneWidget); // 视频卡片上的类型

    // 删除照片：确认后记录和原图都被清掉，视频不受影响。
    await _tapVisible(tester, find.byTooltip('删除照片'));
    expect(find.text('删除照片'), findsOneWidget);
    await tester.tap(find.text('删除'));
    await tester.pump();
    await pumpUntil(
      tester,
      () =>
          !photo.existsSync() &&
          find.text('客厅（1）').evaluate().isEmpty &&
          find.text('封面').evaluate().isEmpty,
    );
    expect(photo.existsSync(), isFalse);
    expect(find.text('删除照片'), findsNothing);
    expect(video.existsSync(), isTrue);
    expect(thumbnail.existsSync(), isTrue);
    ListingDetail? detail = await tester.runAsync<ListingDetail?>(
      () => repository.getListing(id),
    );
    expect(detail!.media.map((m) => m.kind), [MediaKind.video]);

    // 删除视频：记录、视频原文件和缩略图都被清掉，别的房源的媒体不动。
    await _tapVisible(tester, find.byTooltip('删除视频'));
    expect(find.text('删除视频'), findsOneWidget);
    await tester.tap(find.text('删除'));
    await tester.pump();
    await pumpUntil(
      tester,
      () =>
          !video.existsSync() &&
          !thumbnail.existsSync() &&
          find.text('视频').evaluate().isEmpty,
    );
    expect(video.existsSync(), isFalse);
    expect(thumbnail.existsSync(), isFalse);
    detail = await tester.runAsync<ListingDetail?>(
      () => repository.getListing(id),
    );
    expect(detail!.media, isEmpty);
    expect(otherPhoto.existsSync(), isTrue);
    expect(
      (await tester.runAsync<ListingDetail?>(
        () => repository.getListing(otherId),
      ))!.media.single.relativePath,
      'media/2/other.jpg',
    );
  });

  testWidgets('详情页点开照片能查看大图', (tester) async {
    final app = await pumpRoostApp(tester);
    final repository = ListingRepository(app.database);
    final file = _sandboxFile(app, 'media/1/living.png')
      ..createSync(recursive: true)
      ..writeAsBytesSync(photoPngBytes);
    await saveListingForTest(
      tester,
      repository,
      ListingDraft(
        name: '看大图',
        media: [
          MediaDraft(kind: MediaKind.photo, relativePath: 'media/1/living.png'),
        ],
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('看大图'));
    await tester.pumpAndSettle();

    final viewFinder = find.byTooltip('查看照片');
    await tester.ensureVisible(viewFinder);
    await tester.pumpAndSettle();
    await tester.tap(viewFinder);
    await tester.pump();
    await pumpUntil(tester, () => find.text('照片').evaluate().isNotEmpty);
    expect(find.text('照片'), findsOneWidget);
    expect(find.text('房源详情'), findsNothing);
    expect(find.text('无法显示照片'), findsNothing);
    expect(file.existsSync(), isTrue);

    await tester.tap(find.byTooltip('返回'));
    await tester.pumpAndSettle();
    expect(find.text('房源详情'), findsOneWidget);
  });

  testWidgets('编辑表单里删除已有媒体并保存，数据库记录和沙盒文件都被清掉', (tester) async {
    final app = await pumpRoostApp(tester);
    final repository = ListingRepository(app.database);
    final photo = _sandboxFile(app, 'media/1/living.png')
      ..createSync(recursive: true)
      ..writeAsBytesSync(photoPngBytes);
    final kept = _sandboxFile(app, 'media/1/bedroom.png')
      ..createSync(recursive: true)
      ..writeAsBytesSync(photoPngBytes);

    final id = await saveListingForTest(
      tester,
      repository,
      ListingDraft(
        name: '删一张照片',
        media: [
          MediaDraft(kind: MediaKind.photo, relativePath: 'media/1/living.png'),
          MediaDraft(
            kind: MediaKind.photo,
            relativePath: 'media/1/bedroom.png',
            spaceTags: [SpaceTag.bedroom],
          ),
        ],
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('删一张照片'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('编辑'));
    await tester.pumpAndSettle();
    await _openMediaSection(tester);

    // 第一张是未打标签的客厅；通过卡片里的「删除照片」移除它。
    await _tapVisible(tester, find.byTooltip('删除照片').first);
    expect(photo.existsSync(), isTrue);
    await tester.tap(find.text('保存'));
    await tester.pumpAndSettle();
    await pumpUntil(tester, () => !photo.existsSync());

    expect(photo.existsSync(), isFalse);
    expect(kept.existsSync(), isTrue);
    final detail = (await tester.runAsync<ListingDetail?>(
      () => repository.getListing(id),
    ))!;
    expect(detail.media.single.relativePath, 'media/1/bedroom.png');
  });

  testWidgets('表单里移除新导入的媒体、或放弃新建表单，沙盒里的文件都会被清掉', (tester) async {
    final picked = _pickDirectory();
    final first = _pickedFile(picked, 'first.png', photoPngBytes);
    final second = _pickedFile(picked, 'second.png', photoPngBytes);
    final mediaSource = FakeMediaSource(
      photos: {
        MediaOrigin.gallery: [
          PickedMediaFile(path: first.path, kind: MediaKind.photo),
        ],
        MediaOrigin.camera: [
          PickedMediaFile(path: second.path, kind: MediaKind.photo),
        ],
      },
    );
    final app = await pumpRoostApp(tester, mediaSource: mediaSource);
    final mediaDirectory = Directory(p.join(app.mediaDirectory.path, 'media'));

    await tester.tap(find.text('新建房源'));
    await tester.pumpAndSettle();
    await enterField(tester, '名称', '不保存');
    await _openMediaSection(tester);
    await _importMedia(tester, '从相册导入照片', photos: 1, videos: 0);

    final firstFiles = mediaDirectory.listSync().whereType<File>().toList();
    expect(firstFiles, hasLength(1));
    await _tapVisible(tester, find.byTooltip('删除照片'));
    await pumpUntil(tester, () => !firstFiles.single.existsSync());
    expect(firstFiles.single.existsSync(), isFalse);
    expect(find.text('照片'), findsNothing);

    await _importMedia(tester, '拍照', photos: 1, videos: 0);
    final secondFiles = mediaDirectory.listSync().whereType<File>().toList();
    expect(secondFiles, hasLength(1));
    expect(secondFiles.single.path, isNot(firstFiles.single.path));

    // 直接返回、不保存：文件清理掉，数据库里也没有这条房源。
    await tester.tap(find.byTooltip('返回'));
    await tester.pumpAndSettle();
    await pumpUntil(tester, () => !secondFiles.single.existsSync());
    expect(secondFiles.single.existsSync(), isFalse);
    final listings = await tester.runAsync(
      () => app.database.select(app.database.listings).get(),
    );
    expect(listings, isEmpty);
  });
}
