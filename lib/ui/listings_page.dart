import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:roost/data/database/app_database.dart';
import 'package:roost/data/repositories/listing_repository.dart';
import 'package:roost/domain/listing_enums.dart';
import 'package:roost/domain/listing_group_filter.dart';
import 'package:roost/domain/listing_query.dart';
import 'package:roost/i18n/strings.g.dart';
import 'package:roost/providers.dart';
import 'package:roost/ui/group_list_tab.dart';
import 'package:roost/ui/comparison_page.dart';
import 'package:roost/ui/listing_card.dart';
import 'package:roost/ui/listing_enum_labels.dart';
import 'package:roost/ui/listing_form_page.dart';
import 'package:roost/ui/listing_value_format.dart';

/// 房源页：导航栏下分「房源列表」和「分组列表」两个子 tab。
class ListingsPage extends StatelessWidget {
  const ListingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text(context.t.listingsPage.title),
          bottom: TabBar(
            tabs: [
              Tab(text: context.t.listingsPage.listTab),
              Tab(text: context.t.listingsPage.groupsTab),
            ],
          ),
        ),
        body: const TabBarView(children: [ListingListTab(), GroupListTab()]),
      ),
    );
  }
}

/// 房源列表：搜索、排序，按分组、看房状态和月租区间筛选；右下角新建房源。
class ListingListTab extends ConsumerStatefulWidget {
  const ListingListTab({super.key});

  @override
  ConsumerState<ListingListTab> createState() => _ListingListTabState();
}

class _ListingListTabState extends ConsumerState<ListingListTab> {
  late final TextEditingController _searchController;
  late final TextEditingController _minRentController;
  late final TextEditingController _maxRentController;
  String? _minRentError;
  String? _maxRentError;

  /// 三种筛选默认收起，点「筛选」才展开，免得表头把列表挤得只剩一两张卡片。
  bool _filtersExpanded = false;

  @override
  void initState() {
    super.initState();
    final query = ref.read(listingQueryProvider);
    _searchController = TextEditingController(text: query.search);
    _minRentController = TextEditingController(text: _rentText(query.minRent));
    _maxRentController = TextEditingController(text: _rentText(query.maxRent));
  }

  @override
  void dispose() {
    _searchController.dispose();
    _minRentController.dispose();
    _maxRentController.dispose();
    super.dispose();
  }

  /// 按当前条件改出一个新的查询条件。
  void _updateQuery(ListingQuery Function(ListingQuery query) change) {
    ref.read(listingQueryProvider.notifier).update(change);
  }

  /// 月租输入变了：解析成数字写进查询条件；解析不了时提示，这一侧不筛选。
  void _onRentChanged() {
    final minText = _minRentController.text.trim();
    final maxText = _maxRentController.text.trim();
    final minRent = double.tryParse(minText);
    final maxRent = double.tryParse(maxText);
    setState(() {
      _minRentError = _rentError(minText, minRent);
      _maxRentError = _rentError(maxText, maxRent);
    });
    _updateQuery(
      (query) => query.withRentRange(minRent: minRent, maxRent: maxRent),
    );
  }

  String? _rentError(String text, double? value) {
    return text.isNotEmpty && value == null
        ? context.t.listingsPage.rentInvalid
        : null;
  }

  void _clearFilters() {
    _minRentController.clear();
    _maxRentController.clear();
    setState(() {
      _minRentError = null;
      _maxRentError = null;
    });
    _updateQuery((query) => query.withoutFilters());
  }

  @override
  Widget build(BuildContext context) {
    final query = ref.watch(effectiveListingQueryProvider);
    final listingsAsync = ref.watch(listingsProvider);
    final groupsAsync = ref.watch(groupsProvider);
    final linksAsync = ref.watch(listingGroupLinksProvider);
    final coversAsync = ref.watch(coverMediaProvider);
    final selectedIds = ref.watch(effectiveCompareBasketProvider);
    final Widget body;
    if (listingsAsync.hasError ||
        groupsAsync.hasError ||
        linksAsync.hasError ||
        coversAsync.hasError) {
      body = Center(child: Text(context.t.listingsPage.loadFailed));
    } else if (!listingsAsync.hasValue ||
        !groupsAsync.hasValue ||
        !linksAsync.hasValue ||
        !coversAsync.hasValue) {
      body = const Center(child: CircularProgressIndicator());
    } else {
      body = _buildContent(
        context,
        query,
        listingsAsync.value!,
        groupsAsync.value!,
        linksAsync.value!,
        coversAsync.value!,
        selectedIds,
      );
    }

    return Scaffold(
      backgroundColor: Colors.transparent,
      bottomNavigationBar: selectedIds.isEmpty
          ? null
          : _buildCompareBar(context, selectedIds),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (_) => const ListingFormPage()),
        ),
        icon: const Icon(Icons.add),
        label: Text(context.t.listingsPage.newListing),
      ),
      body: body,
    );
  }

  Widget _buildContent(
    BuildContext context,
    ListingQuery query,
    List<Listing> listings,
    List<Group> groups,
    List<ListingGroup> links,
    List<MediaItem> covers,
    List<int> selectedIds,
  ) {
    final groupIdsByListing = <int, Set<int>>{};
    for (final link in links) {
      groupIdsByListing
          .putIfAbsent(link.listingId, () => <int>{})
          .add(link.groupId);
    }
    final coversByListing = {
      for (final cover in covers) cover.listingId: cover.toDraft(),
    };
    final isFiltered = query.search.trim().isNotEmpty || query.hasFilter;

    return Column(
      children: [
        _buildSearchRow(context),
        _buildSortAndFilterRow(context, query),
        if (_filtersExpanded) _buildFilterPanel(context, query, groups),
        Expanded(
          child: listings.isEmpty
              ? Center(
                  child: Text(
                    isFiltered
                        ? context.t.listingsPage.noMatchingListings
                        : context.t.listingsPage.empty,
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.only(top: 8, bottom: 88),
                  itemCount: listings.length,
                  itemBuilder: (context, index) {
                    final listing = listings[index];
                    final groupIds =
                        groupIdsByListing[listing.id] ?? const <int>{};
                    final groupNames = [
                      for (final group in groups)
                        if (groupIds.contains(group.id)) group.name,
                    ];
                    return ListingCard(
                      listing: listing,
                      groupNames: groupNames,
                      cover: coversByListing[listing.id],
                      compareSelected: selectedIds.contains(listing.id),
                      onToggleCompare: () => _toggleCompare(listing),
                    );
                  },
                ),
        ),
      ],
    );
  }

  /// 勾选或取消一套房源加入对比篮；已满 4 套时提示且不加入。
  void _toggleCompare(Listing listing) {
    final added = ref.read(compareBasketProvider.notifier).toggle(listing.id);
    if (!added) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.t.comparison.limitReached)),
      );
    }
  }

  /// 打开对比页；少于 2 套时只提示，不进入。
  void _openCompare(List<int> selectedIds) {
    if (selectedIds.length < 2) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(context.t.comparison.atLeastTwo)));
      return;
    }
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ComparisonPage(listingIds: selectedIds),
      ),
    );
  }

  Widget _buildCompareBar(BuildContext context, List<int> selectedIds) {
    final theme = Theme.of(context);
    return Material(
      color: theme.colorScheme.surface,
      elevation: 2,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
          child: FilledButton.icon(
            onPressed: () => _openCompare(selectedIds),
            icon: const Icon(Icons.compare_arrows),
            label: Text(context.t.comparison.open(count: selectedIds.length)),
          ),
        ),
      ),
    );
  }

  Widget _buildSearchRow(BuildContext context) {
    final labels = context.t.listingsPage;
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
      child: TextFormField(
        controller: _searchController,
        decoration: InputDecoration(
          labelText: labels.search,
          prefixIcon: const Icon(Icons.search),
          border: const OutlineInputBorder(),
        ),
        onChanged: (value) =>
            _updateQuery((current) => current.copyWith(search: value)),
      ),
    );
  }

  Widget _buildSortAndFilterRow(BuildContext context, ListingQuery query) {
    final labels = context.t.listingsPage;
    final filterCount = query.filterCount;
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 8, 4, 0),
      child: Row(
        children: [
          SizedBox(
            width: 136,
            child: DropdownButtonFormField<Object>(
              initialValue: query.sort,
              isExpanded: true,
              decoration: InputDecoration(
                labelText: labels.sort,
                border: const OutlineInputBorder(),
              ),
              items: [
                for (final sort in ListingSort.values)
                  DropdownMenuItem<Object>(
                    value: sort,
                    child: Text(_sortLabel(context, sort)),
                  ),
              ],
              onChanged: (value) {
                if (value is ListingSort) {
                  // 换排序字段时方向回到默认的从高到低（看房日期从近到远）。
                  _updateQuery(
                    (current) =>
                        current.copyWith(sort: value, descending: true),
                  );
                }
              },
            ),
          ),
          IconButton(
            onPressed: () => _updateQuery(
              (current) => current.copyWith(descending: !current.descending),
            ),
            icon: Icon(
              query.descending ? Icons.arrow_downward : Icons.arrow_upward,
            ),
            tooltip: _directionTooltip(context, query.sort, query.descending),
          ),
          const Spacer(),
          TextButton.icon(
            onPressed: () =>
                setState(() => _filtersExpanded = !_filtersExpanded),
            icon: Icon(
              _filtersExpanded ? Icons.expand_less : Icons.expand_more,
            ),
            label: Text(
              filterCount > 0
                  ? labels.filtersActive(count: filterCount)
                  : labels.filters,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterPanel(
    BuildContext context,
    ListingQuery query,
    List<Group> groups,
  ) {
    return Column(
      children: [
        if (groups.isNotEmpty)
          _GroupFilterBar(
            groups: groups,
            filter: query.groups,
            onChanged: (next) =>
                _updateQuery((current) => current.copyWith(groups: next)),
          ),
        _StatusFilterBar(
          selected: query.viewingStatuses,
          onChanged: (status, selected) => _updateQuery(
            (current) => current.toggleViewingStatus(status, selected),
          ),
        ),
        _buildRentRow(context, query),
      ],
    );
  }

  Widget _buildRentRow(BuildContext context, ListingQuery query) {
    final labels = context.t.listingsPage;
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: _RentField(
              controller: _minRentController,
              label: labels.minRent,
              errorText: _minRentError,
              onChanged: _onRentChanged,
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 16),
            child: Text('—'),
          ),
          Expanded(
            child: _RentField(
              controller: _maxRentController,
              label: labels.maxRent,
              errorText: _maxRentError,
              onChanged: _onRentChanged,
            ),
          ),
          if (query.hasFilter)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: TextButton(
                onPressed: _clearFilters,
                child: Text(labels.clearFilters),
              ),
            ),
        ],
      ),
    );
  }
}

/// 排序字段的界面文案。
String _sortLabel(BuildContext context, ListingSort sort) {
  final options = context.t.listingsPage.sortOptions;
  return switch (sort) {
    ListingSort.recentlyUpdated => options.recentlyUpdated,
    ListingSort.monthlyRent => options.monthlyRent,
    ListingSort.overallRating => options.overallRating,
    ListingSort.buildingArea => options.buildingArea,
    ListingSort.viewingDate => options.viewingDate,
  };
}

/// 方向按钮的提示：说的是点下去会换成哪个方向，图标表示当前方向。
String _directionTooltip(
  BuildContext context,
  ListingSort sort,
  bool descending,
) {
  final labels = context.t.listingsPage;
  if (sort.sortsByTime) {
    return descending
        ? labels.sortSwitchOldestFirst
        : labels.sortSwitchNewestFirst;
  }
  return descending ? labels.sortSwitchLowToHigh : labels.sortSwitchHighToLow;
}

/// 月租输入框里的文字；没填时为空串。
String _rentText(double? value) =>
    value == null ? '' : formatListingNumber(value);

/// 房源列表顶部的分组筛选：分组可多选，另有「未分组」。
class _GroupFilterBar extends StatelessWidget {
  const _GroupFilterBar({
    required this.groups,
    required this.filter,
    required this.onChanged,
  });

  final List<Group> groups;
  final ListingGroupFilter filter;
  final ValueChanged<ListingGroupFilter> onChanged;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
      child: Row(
        spacing: 8,
        children: [
          for (final group in groups)
            FilterChip(
              label: Text(group.name),
              selected: filter.groupIds.contains(group.id),
              onSelected: (selected) =>
                  onChanged(filter.toggleGroup(group.id, selected)),
            ),
          FilterChip(
            label: Text(context.t.listingsPage.ungrouped),
            selected: filter.includeUngrouped,
            onSelected: (selected) => onChanged(filter.setUngrouped(selected)),
          ),
        ],
      ),
    );
  }
}

/// 看房状态筛选：五个状态各一个标签，可多选。
class _StatusFilterBar extends StatelessWidget {
  const _StatusFilterBar({required this.selected, required this.onChanged});

  final Set<ViewingStatus> selected;
  final void Function(ViewingStatus status, bool selected) onChanged;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
      child: Row(
        spacing: 8,
        children: [
          for (final status in ViewingStatus.values)
            FilterChip(
              label: Text(status.label),
              selected: selected.contains(status),
              onSelected: (isSelected) => onChanged(status, isSelected),
            ),
        ],
      ),
    );
  }
}

/// 月租区间一侧的输入框：最低或最高月租。
class _RentField extends StatelessWidget {
  const _RentField({
    required this.controller,
    required this.label,
    required this.errorText,
    required this.onChanged,
  });

  final TextEditingController controller;
  final String label;
  final String? errorText;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      decoration: InputDecoration(
        labelText: label,
        errorText: errorText,
        border: const OutlineInputBorder(),
      ),
      onChanged: (_) => onChanged(),
    );
  }
}
