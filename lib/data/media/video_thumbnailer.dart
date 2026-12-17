import 'package:fc_native_video_thumbnail/fc_native_video_thumbnail.dart';

/// 抽视频缩略图的平台边缘；测试里换成假实现。
abstract interface class VideoThumbnailer {
  /// 取 [videoPath] 的首帧写到 [destinationPath]（JPEG）；成功返回 true。
  Future<bool> saveFirstFrame({
    required String videoPath,
    required String destinationPath,
  });
}

/// 用 fc_native_video_thumbnail 3.x 取视频首帧。
///
/// 不传 `at`，默认就是首帧：3.x 在 Android 上对文件路径不支持按时间取帧。
/// 插件的宽高都必须大于 0，格式只支持 JPEG。4.x 要求 iOS 16，工程最低是 iOS 15。
class FcVideoThumbnailer implements VideoThumbnailer {
  const FcVideoThumbnailer();

  /// 缩略图的最大宽高（像素）。
  static const int thumbnailWidth = 320;
  static const int thumbnailHeight = 320;

  @override
  Future<bool> saveFirstFrame({
    required String videoPath,
    required String destinationPath,
  }) {
    return FcNativeVideoThumbnail().saveThumbnailToFile(
      srcFile: videoPath,
      destFile: destinationPath,
      width: thumbnailWidth,
      height: thumbnailHeight,
    );
  }
}
