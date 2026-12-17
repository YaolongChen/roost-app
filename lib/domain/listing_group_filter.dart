import 'package:roost/domain/set_equality.dart';

/// 房源列表的分组筛选条件：选中的分组 id 集合加「未分组」开关。
///
/// 选中的分组之间是「任一满足」的并集；「未分组」可与分组一起选。
/// 没有选中任何条件时不过滤，返回全部房源。
class ListingGroupFilter {
  const ListingGroupFilter({
    this.groupIds = const <int>{},
    this.includeUngrouped = false,
  });

  final Set<int> groupIds;
  final bool includeUngrouped;

  bool get isActive => groupIds.isNotEmpty || includeUngrouped;

  /// 去掉已经不存在的分组 id；没有变化时返回自身。
  ListingGroupFilter retainingGroups(Set<int> existingGroupIds) {
    final retained = {
      for (final id in groupIds)
        if (existingGroupIds.contains(id)) id,
    };
    if (retained.length == groupIds.length) {
      return this;
    }
    return ListingGroupFilter(
      groupIds: retained,
      includeUngrouped: includeUngrouped,
    );
  }

  ListingGroupFilter toggleGroup(int groupId, bool selected) {
    final next = {...groupIds};
    if (selected) {
      next.add(groupId);
    } else {
      next.remove(groupId);
    }
    return ListingGroupFilter(
      groupIds: next,
      includeUngrouped: includeUngrouped,
    );
  }

  ListingGroupFilter setUngrouped(bool selected) {
    return ListingGroupFilter(groupIds: groupIds, includeUngrouped: selected);
  }

  @override
  bool operator ==(Object other) =>
      other is ListingGroupFilter &&
      other.includeUngrouped == includeUngrouped &&
      sameSet(other.groupIds, groupIds);

  @override
  int get hashCode => Object.hash(setHash(groupIds), includeUngrouped);
}
