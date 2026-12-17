import 'package:roost/data/media/media_source.dart';

/// 假的媒体来源：按来源和类型返回用例预先放好的文件，并记下被调用的来源。
class FakeMediaSource implements MediaSource {
  FakeMediaSource({this.photos = const {}, this.videos = const {}});

  /// 相机/相册返回的照片。
  final Map<MediaOrigin, List<PickedMediaFile>> photos;

  /// 相机/相册返回的视频。
  final Map<MediaOrigin, List<PickedMediaFile>> videos;

  final List<MediaOrigin> photoOrigins = [];
  final List<MediaOrigin> videoOrigins = [];

  @override
  Future<List<PickedMediaFile>> pickPhotos({
    required MediaOrigin origin,
  }) async {
    photoOrigins.add(origin);
    return photos[origin] ?? const [];
  }

  @override
  Future<List<PickedMediaFile>> pickVideos({
    required MediaOrigin origin,
  }) async {
    videoOrigins.add(origin);
    return videos[origin] ?? const [];
  }
}
