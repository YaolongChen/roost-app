import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:roost/data/database/app_database.dart';
import 'package:roost/i18n/strings.g.dart';
import 'package:roost/providers.dart';
import 'package:roost/ui/group_list_tab.dart';
import 'package:roost/ui/listing_card.dart';
import 'package:roost/ui/listing_form_page.dart';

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

/// 房源列表：可按分组多选筛选（含「未分组」），右下角新建房源。
class ListingListTab extends ConsumerStatefulWidget {
  const ListingListTab({super.key});

  @override
  ConsumerState<ListingListTab> createState() => _ListingListTabState();
}

class _ListingListTabState extends ConsumerState<ListingListTab> {
  final Set<int> _selectedGroupIds = {};
  bool _selectedUngrouped = false;

  @override
  Widget build(BuildContext context) {
    final listingsAsync = ref.watch(listingsProvider);
    final groupsAsync = ref.watch(groupsProvider);
    final linksAsync = ref.watch(listingGroupLinksProvider);
    final Widget body;
    if (listingsAsync.hasError || groupsAsync.hasError || linksAsync.hasError) {
      body = Center(child: Text(context.t.listingsPage.loadFailed));
    } else if (!listingsAsync.hasValue ||
        !groupsAsync.hasValue ||
        !linksAsync.hasValue) {
      body = const Center(child: CircularProgressIndicator());
    } else {
      body = _buildContent(
        context,
        listingsAsync.value!,
        groupsAsync.value!,
        linksAsync.value!,
      );
    }

    return Scaffold(
      backgroundColor: Colors.transparent,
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
    List<Listing> listings,
    List<Group> groups,
    List<ListingGroup> links,
  ) {
    final groupIdsByListing = <int, Set<int>>{};
    for (final link in links) {
      groupIdsByListing
          .putIfAbsent(link.listingId, () => <int>{})
          .add(link.groupId);
    }
    final knownGroupIds = {for (final group in groups) group.id};
    final selectedGroupIds = _selectedGroupIds.intersection(knownGroupIds);
    final filterActive = selectedGroupIds.isNotEmpty || _selectedUngrouped;
    final filteredListings = [
      for (final listing in listings)
        if (!filterActive ||
            _matchesGroupFilter(
              groupIdsByListing[listing.id] ?? const <int>{},
              selectedGroupIds,
            ))
          listing,
    ];

    return Column(
      children: [
        if (groups.isNotEmpty || listings.isNotEmpty)
          _GroupFilterBar(
            groups: groups,
            selectedGroupIds: selectedGroupIds,
            ungroupedSelected: _selectedUngrouped,
            onGroupToggled: (id, selected) => setState(() {
              if (selected) {
                _selectedGroupIds.add(id);
              } else {
                _selectedGroupIds.remove(id);
              }
            }),
            onUngroupedToggled: (selected) =>
                setState(() => _selectedUngrouped = selected),
          ),
        Expanded(
          child: filteredListings.isEmpty
              ? Center(
                  child: Text(
                    listings.isEmpty
                        ? context.t.listingsPage.empty
                        : context.t.listingsPage.noMatchingListings,
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.only(top: 8, bottom: 88),
                  itemCount: filteredListings.length,
                  itemBuilder: (context, index) {
                    final listing = filteredListings[index];
                    final groupIds =
                        groupIdsByListing[listing.id] ?? const <int>{};
                    final groupNames = [
                      for (final group in groups)
                        if (groupIds.contains(group.id)) group.name,
                    ];
                    return ListingCard(
                      listing: listing,
                      groupNames: groupNames,
                    );
                  },
                ),
        ),
      ],
    );
  }

  /// 选中的分组之间是「任一满足」；「未分组」可与分组一起选。
  bool _matchesGroupFilter(Set<int> listingGroupIds, Set<int> selectedIds) {
    if (_selectedUngrouped && listingGroupIds.isEmpty) {
      return true;
    }
    return listingGroupIds.any(selectedIds.contains);
  }
}

/// 房源列表顶部的分组筛选：分组可多选，另有「未分组」。
class _GroupFilterBar extends StatelessWidget {
  const _GroupFilterBar({
    required this.groups,
    required this.selectedGroupIds,
    required this.ungroupedSelected,
    required this.onGroupToggled,
    required this.onUngroupedToggled,
  });

  final List<Group> groups;
  final Set<int> selectedGroupIds;
  final bool ungroupedSelected;
  final void Function(int groupId, bool selected) onGroupToggled;
  final ValueChanged<bool> onUngroupedToggled;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Wrap(
          spacing: 8,
          runSpacing: 4,
          children: [
            for (final group in groups)
              FilterChip(
                label: Text(group.name),
                selected: selectedGroupIds.contains(group.id),
                onSelected: (selected) => onGroupToggled(group.id, selected),
              ),
            FilterChip(
              label: Text(context.t.listingsPage.ungrouped),
              selected: ungroupedSelected,
              onSelected: onUngroupedToggled,
            ),
          ],
        ),
      ),
    );
  }
}
