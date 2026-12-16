import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// 媒体文件在应用沙盒里的存放位置。
///
/// 数据库只存相对路径；相对的是应用文档目录，媒体文件统一放在它下面的 media 目录里。
class MediaFileStore {
  MediaFileStore(this.root);

  /// 相对路径以这个目录为基准。
  final Directory root;

  /// 应用里的默认位置：应用文档目录。
  static Future<MediaFileStore> inAppSandbox() async {
    return MediaFileStore(await getApplicationDocumentsDirectory());
  }

  File fileOf(String relativePath) => File(p.join(root.path, relativePath));

  /// 删掉这些相对路径对应的文件；文件已经不在的当作删掉了。
  Future<void> deleteFiles(Iterable<String> relativePaths) async {
    for (final relativePath in relativePaths) {
      final file = fileOf(relativePath);
      if (await file.exists()) {
        await file.delete();
      }
    }
  }
}
