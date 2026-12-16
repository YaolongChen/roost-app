import 'dart:io';

import 'package:path/path.dart' as p;

/// 媒体文件在应用沙盒里的存放位置。
///
/// 数据库只存相对路径；相对的是应用文档目录，媒体文件统一放在它下面的 media 目录里。
class MediaFileStore {
  /// [rootDirectory] 给出相对路径的基准目录，到第一次用时才去取。
  MediaFileStore(this.rootDirectory);

  final Future<Directory> Function() rootDirectory;

  /// 删掉这些相对路径对应的文件；文件已经不在的当作删掉了。
  ///
  /// 路径逃出基准目录时抛 [ArgumentError]：删除只允许动基准目录里的文件。
  Future<void> deleteFiles(Iterable<String> relativePaths) async {
    final root = (await rootDirectory()).path;
    for (final relativePath in relativePaths) {
      final path = p.join(root, relativePath);
      if (!p.isWithin(root, path)) {
        throw ArgumentError.value(
          relativePath,
          'relativePath',
          '媒体文件只能放在基准目录里',
        );
      }
      final file = File(path);
      if (await file.exists()) {
        await file.delete();
      }
    }
  }
}
