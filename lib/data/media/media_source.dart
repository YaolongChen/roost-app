import 'package:roost/domain/listing_enums.dart';

/// 媒体从哪来：现场拍摄或相册。
enum MediaOrigin { camera, gallery }

/// 系统返回的一条媒体文件；此时文件还在系统给的临时位置，没进应用沙盒。
class PickedMediaFile {
  const PickedMediaFile({required this.path, required this.kind});

  final String path;
  final MediaKind kind;
}

/// 拍照、录像和从相册选择的平台边缘；测试里换成假实现。
abstract interface class MediaSource {
  Future<List<PickedMediaFile>> pickPhotos({required MediaOrigin origin});

  Future<List<PickedMediaFile>> pickVideos({required MediaOrigin origin});

  /// 选图片当户型草图：纸上画好的草图拍下来，或从相册挑已经拍好的。
  Future<List<PickedMediaFile>> pickFloorPlans({required MediaOrigin origin});
}
