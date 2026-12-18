import 'dart:typed_data';

import 'package:roost/data/backup/backup_platform.dart';

/// 假的文件选择器：返回预设的备份文件，不碰平台通道。
class FakeBackupFilePicker implements BackupFilePicker {
  FakeBackupFilePicker({this.nextFile, this.nextError});

  PickedBackupFile? nextFile;
  Object? nextError;
  int pickCalls = 0;

  @override
  Future<PickedBackupFile?> pickBackupZip() async {
    pickCalls += 1;
    final error = nextError;
    if (error != null) {
      throw error;
    }
    return nextFile;
  }
}

/// 假的临时文件写入：只记录字节，不写磁盘。
class FakeBackupTempFileWriter implements BackupTempFileWriter {
  FakeBackupTempFileWriter({
    this.path = '/fake/roost-backup.zip',
    this.nextError,
  });

  String path;
  Object? nextError;
  Uint8List? writtenBytes;
  int writeCalls = 0;

  @override
  Future<String> writeTempZip(Uint8List bytes) async {
    writeCalls += 1;
    final error = nextError;
    if (error != null) {
      throw error;
    }
    writtenBytes = bytes;
    return path;
  }
}

/// 假的系统分享：记录被分享的路径，不调起分享面板。
class FakeBackupSharer implements BackupSharer {
  FakeBackupSharer({this.nextError});

  final List<String> sharedPaths = [];
  Object? nextError;

  @override
  Future<void> shareBackupZip(String path) async {
    final error = nextError;
    if (error != null) {
      throw error;
    }
    sharedPaths.add(path);
  }
}
