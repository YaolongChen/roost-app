import 'package:roost/domain/listing_enums.dart';
import 'package:roost/domain/listing_group_filter.dart';
import 'package:roost/domain/set_equality.dart';

/// 房源列表的排序字段。
enum ListingSort {
  /// 最近更新。
  recentlyUpdated,

  /// 月租。
  monthlyRent,

  /// 综合评分。
  overallRating,

  /// 建筑面积。
  buildingArea,

  /// 看房日期。
  viewingDate;

  /// 是否按时间排序：方向文案用「从近到远 / 从远到近」，不是「从高到低 / 从低到高」。
  bool get sortsByTime =>
      this == ListingSort.recentlyUpdated || this == ListingSort.viewingDate;
}

/// 房源列表的查询条件：搜索词、排序和三种筛选。
///
/// 搜索、分组、看房状态、月租区间同时生效：都命中才留下。
class ListingQuery {
  const ListingQuery({
    this.search = '',
    this.sort = ListingSort.recentlyUpdated,
    this.descending = true,
    this.groups = const ListingGroupFilter(),
    this.viewingStatuses = const <ViewingStatus>{},
    this.minRent,
    this.maxRent,
  });

  /// 搜索词：按名称和地址匹配，首尾空白忽略。
  final String search;

  /// 排序字段。
  final ListingSort sort;

  /// 降序（从高到低、看房日期从近到远）还是升序；空值始终排在最后。
  final bool descending;

  /// 分组筛选：选中的分组是并集，「未分组」可与分组一起选。
  final ListingGroupFilter groups;

  /// 看房状态筛选：选中的状态是并集，一个都不选时不过滤。
  final Set<ViewingStatus> viewingStatuses;

  /// 月租下限（含）；为空表示不限。启用区间时没填月租的房源不命中。
  final double? minRent;

  /// 月租上限（含）；为空表示不限。
  final double? maxRent;

  /// 生效的筛选条数：每个选中的分组（含「未分组」）和每个选中的看房状态各一条，
  /// 月租区间算一条；搜索词不算筛选。
  int get filterCount =>
      groups.groupIds.length +
      (groups.includeUngrouped ? 1 : 0) +
      viewingStatuses.length +
      (minRent != null || maxRent != null ? 1 : 0);

  /// 是否启用了任何一种筛选；搜索词不算筛选。
  bool get hasFilter => filterCount > 0;

  /// 换搜索词、排序、分组或看房状态；月租区间不变。
  ListingQuery copyWith({
    String? search,
    ListingSort? sort,
    bool? descending,
    ListingGroupFilter? groups,
    Set<ViewingStatus>? viewingStatuses,
  }) {
    return ListingQuery(
      search: search ?? this.search,
      sort: sort ?? this.sort,
      descending: descending ?? this.descending,
      groups: groups ?? this.groups,
      viewingStatuses: viewingStatuses ?? this.viewingStatuses,
      minRent: minRent,
      maxRent: maxRent,
    );
  }

  /// 选中或取消一个看房状态。
  ListingQuery toggleViewingStatus(ViewingStatus status, bool selected) {
    final next = {...viewingStatuses};
    if (selected) {
      next.add(status);
    } else {
      next.remove(status);
    }
    return copyWith(viewingStatuses: next);
  }

  /// 换月租区间：下限和上限各自传值，传 null 表示这一侧不限。
  ListingQuery withRentRange({double? minRent, double? maxRent}) {
    return ListingQuery(
      search: search,
      sort: sort,
      descending: descending,
      groups: groups,
      viewingStatuses: viewingStatuses,
      minRent: minRent,
      maxRent: maxRent,
    );
  }

  /// 去掉全部分组、看房状态和月租区间筛选；搜索词和排序不变。
  ListingQuery withoutFilters() {
    return ListingQuery(search: search, sort: sort, descending: descending);
  }

  @override
  bool operator ==(Object other) =>
      other is ListingQuery &&
      other.search == search &&
      other.sort == sort &&
      other.descending == descending &&
      other.groups == groups &&
      sameSet(other.viewingStatuses, viewingStatuses) &&
      other.minRent == minRent &&
      other.maxRent == maxRent;

  @override
  int get hashCode => Object.hash(
    search,
    sort,
    descending,
    groups,
    setHash(viewingStatuses),
    minRent,
    maxRent,
  );
}
