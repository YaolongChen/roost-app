import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:roost/data/media/media_file_store.dart';
import 'package:roost/data/media/media_importer.dart';
import 'package:roost/data/media/media_source.dart';
import 'package:roost/data/media/video_thumbnailer.dart';
import 'package:roost/domain/listing_enums.dart';

import '../support/fake_video_thumbnailer.dart';
import '../support/media_fixtures.dart';

void main() {
  late Directory root;
  late Directory picked;
  late MediaFileStore store;
  late FakeVideoThumbnailer thumbnailer;
  late MediaImporter importer;

  setUp(() async {
    root = await Directory.systemTemp.createTemp('roost_media_import');
    picked = await Directory.systemTemp.createTemp('roost_media_picked');
    store = MediaFileStore(() async => root);
    thumbnailer = FakeVideoThumbnailer();
    importer = MediaImporter(store, thumbnailer);
  });

  tearDown(() async {
    await root.delete(recursive: true);
    await picked.delete(recursive: true);
  });

  File sandboxFile(String relativePath) =>
      File(p.joinAll([root.path, ...relativePath.split('/')]));

  test('照片原样复制进沙盒的 media 目录，返回相对路径，不生成缩略图', () async {
    final source = File(p.join(picked.path, 'living.png'))
      ..writeAsBytesSync(photoPngBytes);

    final imported = await importer.importPicked(
      PickedMediaFile(path: source.path, kind: MediaKind.photo),
    );

    expect(imported.kind, MediaKind.photo);
    expect(imported.thumbnailRelativePath, isNull);
    expect(thumbnailer.calls, isEmpty);
    expect(p.isAbsolute(imported.relativePath), isFalse);
    expect(imported.relativePath, startsWith('media/'));
    expect(imported.relativePath, endsWith('.png'));
    final copy = sandboxFile(imported.relativePath);
    expect(copy.existsSync(), isTrue);
    expect(copy.readAsBytesSync(), photoPngBytes);
    // 是复制而不是移动：相册里的原文件还在。
    expect(source.existsSync(), isTrue);
    expect(source.readAsBytesSync(), photoPngBytes);
  });

  test('视频原样复制不压缩，并用首帧生成沙盒里的缩略图', () async {
    final videoBytes = [for (var i = 0; i < 512; i++) i % 251];
    final source = File(p.join(picked.path, 'tour.mp4'))
      ..writeAsBytesSync(videoBytes);

    final imported = await importer.importPicked(
      PickedMediaFile(path: source.path, kind: MediaKind.video),
    );

    expect(imported.kind, MediaKind.video);
    expect(imported.relativePath, startsWith('media/'));
    expect(imported.relativePath, endsWith('.mp4'));
    final copy = sandboxFile(imported.relativePath);
    // 逐字节一致：视频没有被转码或压缩。
    expect(copy.readAsBytesSync(), videoBytes);

    expect(thumbnailer.calls, hasLength(1));
    expect(thumbnailer.calls.single.videoPath, copy.path);
    final thumbnailPath = imported.thumbnailRelativePath!;
    expect(p.isAbsolute(thumbnailPath), isFalse);
    expect(thumbnailPath, endsWith('_thumb.jpg'));
    final thumbnail = sandboxFile(thumbnailPath);
    expect(thumbnail.path, thumbnailer.calls.single.destinationPath);
    expect(thumbnail.existsSync(), isTrue);
    expect(thumbnail.readAsBytesSync(), thumbnailJpegBytes);
  });

  test('每次导入都得到不同的相对路径，不会覆盖已有的媒体文件', () async {
    final source = File(p.join(picked.path, 'living.png'))
      ..writeAsBytesSync(photoPngBytes);

    final first = await importer.importPicked(
      PickedMediaFile(path: source.path, kind: MediaKind.photo),
    );
    final second = await importer.importPicked(
      PickedMediaFile(path: source.path, kind: MediaKind.photo),
    );

    expect(second.relativePath, isNot(first.relativePath));
    expect(sandboxFile(first.relativePath).existsSync(), isTrue);
    expect(sandboxFile(second.relativePath).existsSync(), isTrue);
  });

  test('取不到视频首帧时视频照样导入，只是没有缩略图', () async {
    thumbnailer.succeeds = false;
    final source = File(p.join(picked.path, 'tour.mp4'))
      ..writeAsBytesSync([1, 2, 3, 4]);

    final imported = await importer.importPicked(
      PickedMediaFile(path: source.path, kind: MediaKind.video),
    );

    expect(imported.relativePath, startsWith('media/'));
    expect(imported.thumbnailRelativePath, isNull);
    expect(sandboxFile(imported.relativePath).readAsBytesSync(), [1, 2, 3, 4]);
    expect(thumbnailer.calls, hasLength(1));
    expect(
      Directory(p.join(root.path, 'media'))
          .listSync()
          .whereType<File>()
          .where((file) => file.path.endsWith('_thumb.jpg')),
      isEmpty,
    );
  });

  test('缩略图生成抛出异常时也不丢视频', () async {
    final throwing = _ThrowingThumbnailer();
    final throwingImporter = MediaImporter(store, throwing);
    final source = File(p.join(picked.path, 'tour.mp4'))
      ..writeAsBytesSync([9, 8, 7]);

    final imported = await throwingImporter.importPicked(
      PickedMediaFile(path: source.path, kind: MediaKind.video),
    );

    expect(sandboxFile(imported.relativePath).readAsBytesSync(), [9, 8, 7]);
    expect(imported.thumbnailRelativePath, isNull);
  });
}

class _ThrowingThumbnailer implements VideoThumbnailer {
  @override
  Future<bool> saveFirstFrame({
    required String videoPath,
    required String destinationPath,
  }) async {
    throw FileSystemException('no decoder', videoPath);
  }
}
