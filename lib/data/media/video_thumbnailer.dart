import 'package:fc_native_video_thumbnail/fc_native_video_thumbnail.dart';
import 'package:fc_native_video_thumbnail/fc_native_video_thumbnail_platform_interface.dart';

/// 抽视频首帧缩略图的平台边缘；测试里换成假实现。
abstract interface class VideoThumbnailer {
  /// 取 [videoPath] 的首帧写到 [destinationPath]（JPEG）；成功返回 true。
  Future<bool> saveFirstFrame({
    required String videoPath,
    required String destinationPath,
  });
}

/// 用 fc_native_video_thumbnail 3.x 取视频首帧。
///
/// 显式传 `at = 0` 而不是省略：3.0.1 的 Android 实现在没有 `at` 时调用
/// `getScaledFrameAtTime(-1, OPTION_CLOSEST_SYNC)`，取到的是任意代表帧，
/// 不保证是首帧；传 0 微秒才会取时间 0 的那一帧（iOS 实现同样把 null 当 0）。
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
      at: FcVideoThumbnailTime(0, FcVideoThumbnailTimeUnit.microseconds),
    );
  }
}
