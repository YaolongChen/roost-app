import 'dart:io';

import 'package:roost/data/media/video_thumbnailer.dart';

import 'media_fixtures.dart';

/// 一次缩略图生成的调用记录。
class ThumbnailCall {
  const ThumbnailCall({required this.videoPath, required this.destinationPath});

  final String videoPath;
  final String destinationPath;
}

/// 假的视频缩略图生成器：成功时把一张合法的 JPEG 写到目标路径。
class FakeVideoThumbnailer implements VideoThumbnailer {
  FakeVideoThumbnailer({this.succeeds = true});

  /// 设为 false 时模拟取不到首帧。
  bool succeeds;

  final List<ThumbnailCall> calls = [];

  @override
  Future<bool> saveFirstFrame({
    required String videoPath,
    required String destinationPath,
  }) async {
    calls.add(
      ThumbnailCall(videoPath: videoPath, destinationPath: destinationPath),
    );
    if (!succeeds) {
      return false;
    }
    final file = File(destinationPath);
    await file.parent.create(recursive: true);
    await file.writeAsBytes(thumbnailJpegBytes);
    return true;
  }
}
