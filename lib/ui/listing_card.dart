import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:roost/data/database/app_database.dart';
import 'package:roost/i18n/strings.g.dart';
import 'package:roost/ui/listing_delete.dart';
import 'package:roost/ui/listing_detail_page.dart';
import 'package:roost/ui/listing_enum_labels.dart';
import 'package:roost/ui/listing_value_format.dart';

/// 列表里的一条房源：名称、看房状态，以及月租、户型、建筑面积、综合评分。
///
/// 没填的字段显示「未填」，不显示 0 或空白。点卡片进入只读详情页。
class ListingCard extends ConsumerWidget {
  const ListingCard({
    super.key,
    required this.listing,
    this.groupNames = const [],
  });

  final Listing listing;
  final List<String> groupNames;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      child: ListTile(
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => ListingDetailPage(listingId: listing.id),
          ),
        ),
        title: Row(
          children: [
            Expanded(
              child: Text(
                listing.name,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            Chip(label: Text(listing.viewingStatus.label)),
          ],
        ),
        subtitle: Wrap(
          spacing: 16,
          runSpacing: 4,
          children: [
            _SummaryItem(
              label: context.t.fields.monthlyRent,
              value: _numberWithUnit(
                context,
                listing.monthlyRent,
                context.t.units.yuan,
              ),
            ),
            _SummaryItem(
              label: context.t.fields.layout,
              value: _layout(context),
            ),
            _SummaryItem(
              label: context.t.fields.buildingArea,
              value: _numberWithUnit(
                context,
                listing.buildingArea,
                context.t.units.squareMeter,
              ),
            ),
            _SummaryItem(
              label: context.t.fields.overallRating,
              value: _overallRating(context),
            ),
            _SummaryItem(
              label: context.t.fields.groups,
              value: groupNames.isEmpty
                  ? context.t.listingsPage.ungrouped
                  : groupNames.join('、'),
            ),
          ],
        ),
        trailing: IconButton(
          tooltip: context.t.listingDelete.action,
          icon: const Icon(Icons.delete_outline),
          onPressed: () => confirmAndDeleteListing(context, ref, listing.id),
        ),
      ),
    );
  }

  /// 室、厅、卫里填了哪几个就显示哪几个；三个都没填时显示「未填」。
  String _layout(BuildContext context) {
    final parts = <String>[
      if (listing.layoutRooms != null)
        '${listing.layoutRooms}${context.t.units.room}',
      if (listing.layoutHalls != null)
        '${listing.layoutHalls}${context.t.units.hall}',
      if (listing.layoutBathrooms != null)
        '${listing.layoutBathrooms}${context.t.units.bathroom}',
    ];
    return parts.isEmpty ? context.t.common.notFilled : parts.join();
  }

  String _overallRating(BuildContext context) {
    final rating = listing.overallRating;
    if (rating == null) {
      return context.t.common.notFilled;
    }
    return '$rating ${context.t.units.point}';
  }
}

/// 卡片上的一项「字段名 值」。
class _SummaryItem extends StatelessWidget {
  const _SummaryItem({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Text('$label $value');
  }
}

/// 数值加单位；没填时显示「未填」。
String _numberWithUnit(BuildContext context, double? value, String unit) {
  if (value == null) {
    return context.t.common.notFilled;
  }
  return '${formatListingNumber(value)} $unit';
}
