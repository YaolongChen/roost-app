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

  test('writeAt 按原相对路径写回字节，必要时创建父目录并覆盖同名文件', () async {
    await store.writeAt('media/1/living.jpg', Uint8List.fromList([1, 2, 3]));

    final file = File('${root.path}/media/1/living.jpg');
    expect(file.existsSync(), isTrue);
    expect(file.readAsBytesSync(), [1, 2, 3]);

    await store.writeAt('media/1/living.jpg', Uint8List.fromList([4, 5]));
    expect(file.readAsBytesSync(), [4, 5]);
  });

  test('writeAt 拒绝逃出基准目录的路径，基准目录外的文件不受影响', () async {
    final outsideName = '${p.basename(root.path)}_outside';
    final outside = File(p.join(root.parent.path, outsideName, 'secret.jpg'))
      ..createSync(recursive: true);
    addTearDown(() => outside.parent.deleteSync(recursive: true));

    await expectLater(
      store.writeAt('../$outsideName/secret.jpg', Uint8List.fromList([9])),
      throwsArgumentError,
    );
    expect(outside.readAsBytesSync(), isEmpty);
  });

  test('clearMedia 只清掉 media 目录，不动基准目录里的数据库等其它文件', () async {
    final databaseFile = File('${root.path}/roost.sqlite')
      ..writeAsStringSync('db');
    final otherFile = File('${root.path}/note.txt')..writeAsStringSync('note');
    File('${root.path}/media/1/living.jpg')
      ..createSync(recursive: true)
      ..writeAsBytesSync([1]);
    File('${root.path}/media/2/tour.jpg')
      ..createSync(recursive: true)
      ..writeAsBytesSync([2]);

    await store.clearMedia();

    expect(Directory('${root.path}/media').existsSync(), isFalse);
    expect(databaseFile.readAsStringSync(), 'db');
    expect(otherFile.readAsStringSync(), 'note');
  });
}
