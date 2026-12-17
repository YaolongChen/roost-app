import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:roost/data/media/media_file_store.dart';

void main() {
  late Directory root;
  late MediaFileStore store;

  setUp(() async {
    root = await Directory.systemTemp.createTemp('roost_media_store');
    store = MediaFileStore(() async => root);
  });

  tearDown(() async {
    await root.delete(recursive: true);
  });

  test('删掉相对路径对应的文件，文件已经不在的不报错', () async {
    final photo = File('${root.path}/media/1/living.jpg')
      ..createSync(recursive: true);
    final video = File('${root.path}/media/1/tour.mp4')
      ..createSync(recursive: true);

    await store.deleteFiles(['media/1/living.jpg', 'media/1/gone.jpg']);

    expect(photo.existsSync(), isFalse);
    expect(video.existsSync(), isTrue);
  });

  test('把手绘草图的 PNG 字节写进沙盒的 media 目录，返回相对路径', () async {
    final bytes = Uint8List.fromList([137, 80, 78, 71, 13, 10, 26, 10]);

    final relativePath = await store.writeBytes(bytes, extension: '.png');

    expect(p.isAbsolute(relativePath), isFalse);
    expect(relativePath, startsWith('media/'));
    expect(relativePath, endsWith('.png'));
    final file = File(p.joinAll([root.path, ...relativePath.split('/')]));
    expect(file.existsSync(), isTrue);
    expect(file.readAsBytesSync(), bytes);
  });

  test('每次写入都得到不同的相对路径，不会覆盖已有的媒体文件', () async {
    final first = await store.writeBytes(
      Uint8List.fromList([1, 2, 3]),
      extension: '.png',
    );
    final second = await store.writeBytes(
      Uint8List.fromList([4, 5, 6]),
      extension: '.png',
    );

    expect(second, isNot(first));
    expect(
      File(p.joinAll([root.path, ...first.split('/')])).readAsBytesSync(),
      [1, 2, 3],
    );
    expect(
      File(p.joinAll([root.path, ...second.split('/')])).readAsBytesSync(),
      [4, 5, 6],
    );
  });

  test('相对路径逃出基准目录时拒绝，基准目录外的文件不受影响', () async {
    final outside = File(
      '${root.path}/../${p.basename(root.path)}_outside/secret.jpg',
    )..createSync(recursive: true);
    addTearDown(() => outside.parent.deleteSync(recursive: true));

    await expectLater(
      store.deleteFiles(['../${p.basename(root.path)}_outside/secret.jpg']),
      throwsArgumentError,
    );
    expect(outside.existsSync(), isTrue);
  });
}
