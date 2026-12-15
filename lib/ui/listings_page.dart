import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:roost/i18n/strings.g.dart';
import 'package:roost/providers.dart';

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

/// 房源列表：还没有房源时显示空状态。
class ListingListTab extends ConsumerWidget {
  const ListingListTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ref.watch(listingsProvider).when(
      data: (listings) => listings.isEmpty
          ? Center(child: Text(context.t.listingsPage.empty))
          : ListView(
              children: [
                for (final listing in listings)
                  ListTile(title: Text(listing.name)),
              ],
            ),
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stackTrace) =>
          Center(child: Text(context.t.listingsPage.loadFailed)),
    );
  }
}

/// 分组列表：还没有分组时显示空状态。
class GroupListTab extends ConsumerWidget {
  const GroupListTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ref.watch(groupsProvider).when(
      data: (groups) => groups.isEmpty
          ? Center(child: Text(context.t.listingsPage.groupsEmpty))
          : ListView(
              children: [
                for (final group in groups)
                  ListTile(title: Text(group.name)),
              ],
            ),
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stackTrace) =>
          Center(child: Text(context.t.listingsPage.loadFailed)),
    );
  }
}
