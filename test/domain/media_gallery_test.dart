import 'package:flutter_test/flutter_test.dart';
import 'package:roost/domain/listing_draft.dart';
import 'package:roost/domain/listing_enums.dart';
import 'package:roost/domain/media_gallery.dart';

MediaDraft _photo(String name, {List<SpaceTag>? tags}) {
  return MediaDraft(
    kind: MediaKind.photo,
    relativePath: 'media/$name.jpg',
    spaceTags: tags,
  );
}

void main() {
  test('照片按标签分组，一张照片可以出现在多个标签组；未打标签和空标签同属未打标签组', () {
    final a = _photo('a', tags: [SpaceTag.balcony, SpaceTag.livingRoom]);
    final b = _photo('b', tags: [SpaceTag.bedroom]);
    final c = _photo('c');
    final d = _photo('d', tags: []);

    final groups = groupMediaForBrowser([a, b, c, d]);

    expect(groups.map((group) => group.runtimeType), [
      MediaTagGroup,
      MediaTagGroup,
      MediaTagGroup,
      MediaUntaggedGroup,
    ]);
    expect((groups[0] as MediaTagGroup).tag, SpaceTag.livingRoom);
    expect(groups[0].items, [a]);
    expect((groups[1] as MediaTagGroup).tag, SpaceTag.bedroom);
    expect(groups[1].items, [b]);
    expect((groups[2] as MediaTagGroup).tag, SpaceTag.balcony);
    expect(groups[2].items, [a]);
    expect(groups[3].items, [c, d]);
  });

  test('视频和户型草图各成一组排在照片后面；没有媒体时没有分组', () {
    final photo = _photo('a');
    final video = MediaDraft(
      kind: MediaKind.video,
      relativePath: 'media/tour.mp4',
      thumbnailRelativePath: 'media/tour_thumb.jpg',
    );
    final plan = MediaDraft(
      kind: MediaKind.floorPlan,
      relativePath: 'media/plan.png',
    );

    final groups = groupMediaForBrowser([video, plan, photo]);

    expect(groups.map((group) => group.runtimeType), [
      MediaUntaggedGroup,
      MediaVideoGroup,
      MediaFloorPlanGroup,
    ]);
    expect(groups[0].items, [photo]);
    expect(groups[1].items, [video]);
    expect(groups[2].items, [plan]);
    expect(groupMediaForBrowser([]), isEmpty);
  });
}
