import 'package:roost/domain/listing_draft.dart';
import 'package:roost/domain/listing_enums.dart';

/// 详情页里的一组媒体。
sealed class MediaBrowserGroup {
  const MediaBrowserGroup(this.items);

  final List<MediaDraft> items;
}

/// 带某个空间标签的照片。
class MediaTagGroup extends MediaBrowserGroup {
  const MediaTagGroup(this.tag, super.items);

  final SpaceTag tag;
}

/// 一张标签都没打的照片。
class MediaUntaggedGroup extends MediaBrowserGroup {
  const MediaUntaggedGroup(super.items);
}

/// 视频。
class MediaVideoGroup extends MediaBrowserGroup {
  const MediaVideoGroup(super.items);
}

/// 户型草图。
class MediaFloorPlanGroup extends MediaBrowserGroup {
  const MediaFloorPlanGroup(super.items);
}

/// 按空间标签把照片分组，供详情页浏览。
///
/// 顺序固定：先按 [SpaceTag.values] 的标签各一组，再是未打标签的照片、
/// 视频、户型草图；空组不出现。一张照片可以打多个标签，会出现在每个
/// 对应标签的组里；没打标签或标签为空列表的照片都算未打标签。
List<MediaBrowserGroup> groupMediaForBrowser(List<MediaDraft> media) {
  final groups = <MediaBrowserGroup>[];

  final photos = [
    for (final item in media)
      if (item.kind == MediaKind.photo) item,
  ];
  for (final tag in SpaceTag.values) {
    final items = [
      for (final photo in photos)
        if (photo.spaceTags?.contains(tag) ?? false) photo,
    ];
    if (items.isNotEmpty) {
      groups.add(MediaTagGroup(tag, items));
    }
  }
  final untagged = [
    for (final photo in photos)
      if (photo.spaceTags == null || photo.spaceTags!.isEmpty) photo,
  ];
  if (untagged.isNotEmpty) {
    groups.add(MediaUntaggedGroup(untagged));
  }
  final videos = [
    for (final item in media)
      if (item.kind == MediaKind.video) item,
  ];
  if (videos.isNotEmpty) {
    groups.add(MediaVideoGroup(videos));
  }
  final floorPlans = [
    for (final item in media)
      if (item.kind == MediaKind.floorPlan) item,
  ];
  if (floorPlans.isNotEmpty) {
    groups.add(MediaFloorPlanGroup(floorPlans));
  }
  return groups;
}
