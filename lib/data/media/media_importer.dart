import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:roost/data/media/media_file_store.dart';
import 'package:roost/data/media/media_source.dart';
import 'package:roost/data/media/video_thumbnailer.dart';
import 'package:roost/domain/listing_enums.dart';

/// 一条已经复制进沙盒的媒体：相对路径加视频缩略图的相对路径。
class ImportedMedia {
  const ImportedMedia({
    required this.kind,
    required this.relativePath,
    this.thumbnailRelativePath,
  });

  final MediaKind kind;
  final String relativePath;
  final String? thumbnailRelativePath;
}

/// 把系统选到的媒体复制进应用沙盒；视频额外取首帧生成缩略图。
class MediaImporter {
  MediaImporter(this._store, this._thumbnailer);

  final MediaFileStore _store;
  final VideoThumbnailer _thumbnailer;

  /// 导入一条系统返回的媒体文件。
  ///
  /// 视频和照片都是原样复制，不压缩、不转码；视频的缩略图放在同目录，
  /// 文件名加 `_thumb.jpg`。缩略图取不到时视频照样导入，只是没有缩略图。
  Future<ImportedMedia> importPicked(PickedMediaFile picked) async {
    final relativePath = await _store.copyInto(picked.path);
    if (picked.kind != MediaKind.video) {
      return ImportedMedia(kind: picked.kind, relativePath: relativePath);
    }
    final thumbnailRelativePath = await _createVideoThumbnail(relativePath);
    return ImportedMedia(
      kind: picked.kind,
      relativePath: relativePath,
      thumbnailRelativePath: thumbnailRelativePath,
    );
  }

  Future<String?> _createVideoThumbnail(String videoRelativePath) async {
    final thumbnailRelativePath = p.posix.join(
      p.posix.dirname(videoRelativePath),
      '${p.posix.basenameWithoutExtension(videoRelativePath)}_thumb.jpg',
    );
    File? thumbnailFile;
    try {
      final videoFile = await _store.resolveFile(videoRelativePath);
      thumbnailFile = await _store.resolveFile(thumbnailRelativePath);
      await thumbnailFile.parent.create(recursive: true);
      final saved = await _thumbnailer.saveFirstFrame(
        videoPath: videoFile.path,
        destinationPath: thumbnailFile.path,
      );
      if (saved && await thumbnailFile.exists()) {
        return thumbnailRelativePath;
      }
    } catch (_) {
      // 缩略图生成失败不阻断视频导入；详情页对没有缩略图的视频显示占位图标。
    }
    if (thumbnailFile != null) {
      try {
        if (await thumbnailFile.exists()) {
          await thumbnailFile.delete();
        }
      } catch (_) {
        // 清理失败不影响导入结果。
      }
    }
    return null;
  }
}
