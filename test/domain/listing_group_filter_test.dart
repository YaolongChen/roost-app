import 'package:flutter_test/flutter_test.dart';
import 'package:roost/domain/listing_group_filter.dart';

void main() {
  test('没有选中任何条件时不过滤', () {
    const filter = ListingGroupFilter();

    expect(filter.isActive, isFalse);
    expect(filter.matches(const <int>{}), isTrue);
    expect(filter.matches({1}), isTrue);
  });

  test('选中的多个分组是并集，未选中的分组不命中', () {
    const filter = ListingGroupFilter(groupIds: {1, 2});

    expect(filter.matches({2}), isTrue);
    expect(filter.matches({1, 3}), isTrue);
    expect(filter.matches({3}), isFalse);
    expect(filter.matches(const <int>{}), isFalse);
  });

  test('未分组只命中没有任何分组的房源，也能与分组一起选', () {
    const ungroupedOnly = ListingGroupFilter(includeUngrouped: true);
    expect(ungroupedOnly.matches(const <int>{}), isTrue);
    expect(ungroupedOnly.matches({1}), isFalse);

    const withGroup = ListingGroupFilter(groupIds: {1}, includeUngrouped: true);
    expect(withGroup.matches(const <int>{}), isTrue);
    expect(withGroup.matches({1}), isTrue);
    expect(withGroup.matches({2}), isFalse);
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
}
