import 'dart:io';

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
