import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:roost/data/database/app_database.dart';
import 'package:roost/data/repositories/listing_repository.dart';
import 'package:roost/domain/listing_enums.dart';
import 'package:roost/i18n/strings.g.dart';
import 'package:roost/ui/group_labels.dart';
import 'package:roost/ui/listing_delete.dart';
import 'package:roost/ui/listing_detail_page.dart';
import 'package:roost/ui/listing_enum_labels.dart';
import 'package:roost/ui/listing_value_format.dart';
import 'package:roost/ui/media_thumbnail.dart';

/// 列表里的一条房源：封面、名称、地址，以及月租、户型、建筑面积、综合评分、
/// 看房状态和所属分组。
///
/// 没填的字段显示「未填」，不显示 0 或空白；地址为空时显示「未定位」。点卡片进入只读详情页。
class ListingCard extends ConsumerWidget {
  const ListingCard({
    super.key,
    required this.listing,
    this.groupNames = const [],
    this.cover,
    this.compareSelected = false,
    this.onToggleCompare,
  });

  final Listing listing;
  final List<String> groupNames;

  /// 封面照片；没有封面时显示占位图标。
  final MediaDraft? cover;

  /// 是否已勾选进对比篮。
  final bool compareSelected;

  /// 勾选或取消对比；为空时不显示可操作的勾选框。
  final VoidCallback? onToggleCompare;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final coverMedia = cover;
    return Card(
      child: ListTile(
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => ListingDetailPage(listingId: listing.id),
          ),
        ),
        leading: SizedBox(
          width: 72,
          height: 72,
          child: Stack(
            children: [
              Positioned.fill(
                child: coverMedia == null
                    ? const MediaPlaceholder(kind: MediaKind.photo)
                    : MediaThumbnail(
                        media: coverMedia,
                        semanticLabel: context.t.listingsPage.coverOf(
                          name: listing.name,
                        ),
                      ),
              ),
              Positioned(
                left: 0,
                top: 0,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surface
                        .withValues(alpha: 0.9),
                    shape: BoxShape.circle,
                  ),
                  child: Tooltip(
                    message: _compareLabel(context),
                    child: Checkbox(
                      value: compareSelected,
                      semanticLabel: _compareLabel(context),
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      visualDensity: VisualDensity.compact,
                      onChanged: onToggleCompare == null
                          ? null
                          : (_) => onToggleCompare!(),
                    ),
                  ),
                ),
              ),
            ],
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
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(_addressText(context)),
            const SizedBox(height: 4),
            Wrap(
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
                  value: groupNamesLabel(groupNames),
                ),
              ],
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

  /// 对比勾选框的提示与语义标签，带上房源名称便于区分。
  String _compareLabel(BuildContext context) {
    return compareSelected
        ? context.t.comparison.deselectListing(name: listing.name)
        : context.t.comparison.selectListing(name: listing.name);
  }

  /// 地址；没填或只有空白时显示「未定位」。
  String _addressText(BuildContext context) {
    final address = listing.address?.trim();
    return address == null || address.isEmpty
        ? context.t.location.notLocated
        : address;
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
