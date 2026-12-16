import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:roost/i18n/strings.g.dart';
import 'package:roost/providers.dart';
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

/// 房源列表：还没有房源时显示空状态，右下角新建房源。
class ListingListTab extends ConsumerWidget {
  const ListingListTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (_) => const ListingFormPage()),
        ),
        icon: const Icon(Icons.add),
        label: Text(context.t.listingsPage.newListing),
      ),
      body: ref
          .watch(listingsProvider)
          .when(
            data: (listings) => listings.isEmpty
                ? Center(child: Text(context.t.listingsPage.empty))
                : ListView.builder(
                    padding: const EdgeInsets.only(top: 8, bottom: 88),
                    itemCount: listings.length,
                    itemBuilder: (context, index) =>
                        ListingCard(listing: listings[index]),
                  ),
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (error, stackTrace) =>
                Center(child: Text(context.t.listingsPage.loadFailed)),
          ),
    );
  }
}

/// 分组列表：还没有分组时显示空状态。
class GroupListTab extends ConsumerWidget {
  const GroupListTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ref
        .watch(groupsProvider)
        .when(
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
