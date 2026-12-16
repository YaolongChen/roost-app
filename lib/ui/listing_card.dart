import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:roost/data/database/app_database.dart';
import 'package:roost/i18n/strings.g.dart';
import 'package:roost/ui/listing_delete.dart';
import 'package:roost/ui/listing_enum_labels.dart';

/// 列表里的一条房源：名称、看房状态，以及月租、户型、建筑面积、综合评分。
///
/// 没填的字段显示「未填」，不显示 0 或空白。
class ListingCard extends ConsumerWidget {
  const ListingCard({super.key, required this.listing});

  final Listing listing;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      child: ListTile(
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
              value: _monthlyRent(context),
            ),
            _SummaryItem(
              label: context.t.fields.layout,
              value: _layout(context),
            ),
            _SummaryItem(
              label: context.t.fields.buildingArea,
              value: _buildingArea(context),
            ),
            _SummaryItem(
              label: context.t.fields.overallRating,
              value: _overallRating(context),
            ),
          ],
        ),
        trailing: PopupMenuButton<_ListingCardAction>(
          tooltip: context.t.listingCard.moreActions,
          icon: const Icon(Icons.more_vert),
          onSelected: (action) {
            switch (action) {
              case _ListingCardAction.delete:
                confirmAndDeleteListing(context, ref, listing.id);
            }
          },
          itemBuilder: (context) => [
            PopupMenuItem(
              value: _ListingCardAction.delete,
              child: Text(context.t.listingDelete.action),
            ),
          ],
        ),
      ),
    );
  }

  String _monthlyRent(BuildContext context) {
    final rent = listing.monthlyRent;
    if (rent == null) {
      return context.t.listingCard.notFilled;
    }
    return '${_formatNumber(rent)} ${context.t.units.yuan}';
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
    return parts.isEmpty ? context.t.listingCard.notFilled : parts.join();
  }

  String _buildingArea(BuildContext context) {
    final area = listing.buildingArea;
    if (area == null) {
      return context.t.listingCard.notFilled;
    }
    return '${_formatNumber(area)} ${context.t.units.squareMeter}';
  }

  String _overallRating(BuildContext context) {
    final rating = listing.overallRating;
    if (rating == null) {
      return context.t.listingCard.notFilled;
    }
    return '$rating ${context.t.units.point}';
  }
}

enum _ListingCardAction { delete }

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

/// 整数值不带小数点，其余原样显示。
String _formatNumber(double value) {
  if (value == value.roundToDouble() && value.abs() < 1e15) {
    return value.toInt().toString();
  }
  return value.toString();
}
