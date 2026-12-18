import 'dart:io';
import 'dart:typed_data';

import 'package:path/path.dart' as p;

/// 媒体文件在应用沙盒里的存放位置。
///
/// 数据库只存相对路径；相对的是应用文档目录，媒体文件统一放在它下面的 media 目录里。
class MediaFileStore {
  /// [rootDirectory] 给出相对路径的基准目录，到第一次用时才去取。
  MediaFileStore(this.rootDirectory);

  final Future<Directory> Function() rootDirectory;

  Future<Directory>? _root;
  int _sequence = 0;

  /// 相对路径的基准目录；取到一次后缓存下来。
  Future<Directory> root() => _root ??= rootDirectory();

  /// 把一个外部文件原样复制进沙盒的 media 目录，返回相对基准目录的路径。
  ///
  /// 只复制字节，不改内容：视频不会被压缩或转码。路径用 `/` 分隔，和数据库里
  /// 既有媒体路径的写法一致。每次复制都生成一个新文件名，不覆盖已有媒体。
  Future<String> copyInto(String sourcePath) async {
    final source = File(sourcePath);
    if (!await source.exists()) {
      throw FileSystemException('要导入的媒体文件不存在', sourcePath);
    }
    final destination = await _newMediaFile(p.extension(sourcePath));
    await source.copy(destination.file.path);
    return destination.relativePath;
  }

  /// 把内存里的字节写成沙盒 media 目录里的一个新文件，返回相对基准目录的路径。
  ///
  /// 白板画好的草图就是这样存成 PNG 的。[extension] 带点，例如 `.png`。
  /// 每次写入都生成一个新文件名，不覆盖已有媒体。
  Future<String> writeBytes(
    Uint8List bytes, {
    required String extension,
  }) async {
    final destination = await _newMediaFile(extension);
    await destination.file.writeAsBytes(bytes, flush: true);
    return destination.relativePath;
  }

  /// 把字节写到指定的相对路径，必要时创建父目录；同名文件会被覆盖。
  ///
  /// 导入备份时按导出时的相对路径写回媒体文件。路径逃出基准目录或含 `..`
  /// 分段时抛 [ArgumentError]。
  Future<void> writeAt(String relativePath, Uint8List bytes) async {
    final file = await resolveFile(relativePath);
    await file.parent.create(recursive: true);
    await file.writeAsBytes(bytes, flush: true);
  }

  /// 清空基准目录下的 media 目录，不动基准目录里的数据库等其它文件。
  Future<void> clearMedia() async {
    final rootDirectory = await root();
    final mediaDirectory = Directory(
      _absolutePath(rootDirectory.path, 'media'),
    );
    if (await mediaDirectory.exists()) {
      await mediaDirectory.delete(recursive: true);
    }
  }

  /// 在 media 目录里挑一个还没被占用的新文件名。
  Future<_NewMediaFile> _newMediaFile(String extension) async {
    final rootDirectory = await root();
    await Directory(_absolutePath(rootDirectory.path, 'media'))
        .create(recursive: true);

    String relativePath;
    File file;
    do {
      _sequence += 1;
      relativePath = p.posix.join(
        'media',
        '${DateTime.now().microsecondsSinceEpoch}_$_sequence$extension',
      );
      file = await resolveFile(relativePath);
    } while (await file.exists());
    return _NewMediaFile(relativePath, file);
  }

  /// 把相对路径解析成基准目录里的文件；路径逃出基准目录时抛 [ArgumentError]。
  Future<File> resolveFile(String relativePath) async {
    final rootPath = (await root()).path;
    if (!isSafeMediaRelativePath(relativePath)) {
      throw ArgumentError.value(relativePath, 'relativePath', '媒体文件只能放在基准目录里');
    }
    final path = _absolutePath(rootPath, relativePath);
    if (!p.isWithin(rootPath, path)) {
      throw ArgumentError.value(relativePath, 'relativePath', '媒体文件只能放在基准目录里');
    }
    return File(path);
  }

  /// 读出相对路径对应文件的字节。
  ///
  /// 同步读完并立刻关掉文件句柄：异步读还挂着时文件会被锁住（Windows 上尤其明显），
  /// 删除媒体时可能删不掉。媒体文件都在本地沙盒里，读的也是预览或查看页要用的图。
  Future<Uint8List> readBytes(String relativePath) async {
    final file = await resolveFile(relativePath);
    return file.readAsBytesSync();
  }

  /// 删掉这些相对路径对应的文件；文件已经不在的当作删掉了。
  ///
  /// 路径逃出基准目录时抛 [ArgumentError]：删除只允许动基准目录里的文件。
  Future<void> deleteFiles(Iterable<String> relativePaths) async {
    for (final relativePath in relativePaths) {
      final file = await resolveFile(relativePath);
      if (await file.exists()) {
        await file.delete();
      }
    }
  }

  /// 相对路径按 `/` 或 `\` 分段后接到基准目录后面。
  String _absolutePath(String rootPath, String relativePath) {
    return p.joinAll([rootPath, ...relativePath.split(RegExp(r'[\\/]'))]);
  }
}

/// 相对路径是否是安全的沙盒内路径：非空、不是绝对路径、不含 `..` 分段。
bool isSafeMediaRelativePath(String relativePath) {
  if (relativePath.trim().isEmpty ||
      p.isAbsolute(relativePath) ||
      p.posix.isAbsolute(relativePath) ||
      p.windows.isAbsolute(relativePath)) {
    return false;
  }
  final segments = relativePath.split(RegExp(r'[\\/]'));
  return !segments.contains('..');
}

/// 沙盒里一个还没被占用的新媒体文件：相对路径加它对应的文件。
class _NewMediaFile {
  const _NewMediaFile(this.relativePath, this.file);

  final String relativePath;
  final File file;
}
