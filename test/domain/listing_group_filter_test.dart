import 'package:flutter_test/flutter_test.dart';
import 'package:roost/domain/listing_group_filter.dart';

void main() {
  test('没有选中任何条件时筛选不生效', () {
    const filter = ListingGroupFilter();

    expect(filter.isActive, isFalse);
    expect(const ListingGroupFilter(groupIds: {1}).isActive, isTrue);
    expect(const ListingGroupFilter(includeUngrouped: true).isActive, isTrue);
  });

  test('切换分组与未分组不改原筛选，已删除的分组 id 会被剔除', () {
    const filter = ListingGroupFilter(groupIds: {1, 2});

    final toggledOn = filter.toggleGroup(3, true);
    final toggledOff = filter.toggleGroup(1, false);
    final ungrouped = filter.setUngrouped(true);
    expect(filter.groupIds, {1, 2});
    expect(toggledOn.groupIds, {1, 2, 3});
    expect(toggledOff.groupIds, {2});
    expect(ungrouped.includeUngrouped, isTrue);
    expect(ungrouped.groupIds, {1, 2});

    expect(filter.retainingGroups({2, 3}).groupIds, {2});
    expect(identical(filter.retainingGroups({1, 2}), filter), isTrue);
  });

  test('筛选条件相等不看分组 id 的顺序', () {
    expect(
      const ListingGroupFilter(groupIds: {1, 2}),
      const ListingGroupFilter(groupIds: {2, 1}),
    );
    expect(
      const ListingGroupFilter(groupIds: {1}),
      isNot(const ListingGroupFilter(groupIds: {1}, includeUngrouped: true)),
    );
    expect(
      const ListingGroupFilter(groupIds: {1}),
      isNot(const ListingGroupFilter(groupIds: {1, 2})),
    );
  });
}
