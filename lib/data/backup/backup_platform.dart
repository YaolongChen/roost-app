import 'dart:io';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

/// 用户从文件选择器选中的备份文件。
class PickedBackupFile {
  const PickedBackupFile({required this.name, required this.bytes});

  final String name;
  final Uint8List bytes;
}

/// 选择备份 ZIP 的平台边缘；用户取消时返回 null。测试里换成假实现。
abstract interface class BackupFilePicker {
  Future<PickedBackupFile?> pickBackupZip();
}

/// 用系统文件选择器取一个 `.zip` 文件，并读出字节。
///
/// [PlatformFile] 不能伪造，所以界面只依赖这个自有接口。
class FilePickerBackupFilePicker implements BackupFilePicker {
  const FilePickerBackupFilePicker();

  @override
  Future<PickedBackupFile?> pickBackupZip() async {
    final file = await FilePicker.pickFile(
      type: FileType.custom,
      allowedExtensions: const ['zip'],
    );
    if (file == null) {
      return null;
    }
    final bytes = await file.readAsBytes();
    return PickedBackupFile(name: file.name, bytes: bytes);
  }
}

/// 把导出的 ZIP 写到临时文件，返回绝对路径。测试里换成假实现。
abstract interface class BackupTempFileWriter {
  Future<String> writeTempZip(Uint8List bytes);
}

/// 在系统临时目录里生成备份文件；文件名带时间戳，避免重名。
class PathProviderBackupTempFileWriter implements BackupTempFileWriter {
  const PathProviderBackupTempFileWriter();

  @override
  Future<String> writeTempZip(Uint8List bytes) async {
    final directory = await getTemporaryDirectory();
    final now = DateTime.now();
    String two(int value) => value.toString().padLeft(2, '0');
    final stamp =
        '${now.year}${two(now.month)}${two(now.day)}_'
        '${two(now.hour)}${two(now.minute)}${two(now.second)}';
    final file = File(p.join(directory.path, 'roost-backup-$stamp.zip'));
    await file.writeAsBytes(bytes, flush: true);
    return file.path;
  }
}

/// 调起系统分享面板发出备份 ZIP 的平台边缘；测试里换成假实现。
abstract interface class BackupSharer {
  Future<void> shareBackupZip(String path);
}

/// 用 share_plus 的系统分享面板分享 ZIP 文件。
class SharePlusBackupSharer implements BackupSharer {
  const SharePlusBackupSharer();

  @override
  Future<void> shareBackupZip(String path) async {
    await SharePlus.instance.share(
      ShareParams(files: [XFile(path, mimeType: 'application/zip')]),
    );
  }
}
