import 'package:image_picker/image_picker.dart';
import 'package:roost/data/media/media_source.dart';
import 'package:roost/domain/listing_enums.dart';

/// 用 image_picker 实现媒体来源：拍摄用相机，相册可以一次选多张。
class ImagePickerMediaSource implements MediaSource {
  ImagePickerMediaSource([ImagePicker? picker])
    : _picker = picker ?? ImagePicker();

  final ImagePicker _picker;

  @override
  Future<List<PickedMediaFile>> pickPhotos({
    required MediaOrigin origin,
  }) async {
    return _pickImages(origin, MediaKind.photo);
  }

  @override
  Future<List<PickedMediaFile>> pickVideos({
    required MediaOrigin origin,
  }) async {
    if (origin == MediaOrigin.camera) {
      final file = await _picker.pickVideo(source: ImageSource.camera);
      return [
        if (file != null)
          PickedMediaFile(path: file.path, kind: MediaKind.video),
      ];
    }
    final files = await _picker.pickMultiVideo();
    return [
      for (final file in files)
        PickedMediaFile(path: file.path, kind: MediaKind.video),
    ];
  }

  @override
  Future<List<PickedMediaFile>> pickFloorPlans({
    required MediaOrigin origin,
  }) async {
    return _pickImages(origin, MediaKind.floorPlan);
  }

  /// 相机一次拍一张，相册可以一次选多张。
  Future<List<PickedMediaFile>> _pickImages(
    MediaOrigin origin,
    MediaKind kind,
  ) async {
    if (origin == MediaOrigin.camera) {
      final file = await _picker.pickImage(source: ImageSource.camera);
      return [if (file != null) PickedMediaFile(path: file.path, kind: kind)];
    }
    final files = await _picker.pickMultiImage();
    return [
      for (final file in files) PickedMediaFile(path: file.path, kind: kind),
    ];
  }
}
