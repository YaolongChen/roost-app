import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:roost/data/repositories/listing_repository.dart';
import 'package:roost/domain/listing_comparison.dart';
import 'package:roost/domain/listing_enums.dart';
import 'package:roost/domain/listing_fields.dart';
import 'package:roost/i18n/strings.g.dart';
import 'package:roost/providers.dart';
import 'package:roost/ui/cost_metrics_format.dart';
import 'package:roost/ui/listing_enum_labels.dart';
import 'package:roost/ui/listing_field_format.dart';
import 'package:roost/ui/listing_field_labels.dart';
import 'package:roost/ui/listing_value_format.dart';

/// 对比页：把对比篮里选中的房源并排成表，按五个分区列出全部字段。
///
/// 两个开关：只看差异（一方未填也算不同）、隐藏全空（与只看差异同时打开时
/// 全空行仍然隐藏）。照片不显示图片，只显示张数。
class ComparisonPage extends ConsumerStatefulWidget {
  const ComparisonPage({super.key, required this.listingIds});

  final List<int> listingIds;

  @override
  ConsumerState<ComparisonPage> createState() => _ComparisonPageState();
}

class _ComparisonPageState extends ConsumerState<ComparisonPage> {
  List<ListingDraft> _drafts = const [];
  bool _loading = true;
  bool _loadFailed = false;
  bool _differencesOnly = false;
  bool _hideAllEmpty = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final repository = ref.read(listingRepositoryProvider);
    try {
      final drafts = <ListingDraft>[];
      final missingIds = <int>[];
      for (final id in widget.listingIds) {
        final detail = await repository.getListing(id);
        if (detail == null) {
          missingIds.add(id);
        } else {
          drafts.add(detail.toDraft());
        }
      }
      if (missingIds.isNotEmpty) {
        final basket = ref.read(compareBasketProvider.notifier);
        for (final id in missingIds) {
          basket.remove(id);
        }
      }
      if (!mounted) {
        return;
      }
      setState(() {
        _drafts = drafts;
        _loading = false;
        _loadFailed = false;
      });
    } catch (_) {
      if (!mounted) {
        return;
      }
      setState(() {
        _loading = false;
        _loadFailed = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.t.comparison.title)),
      body: _buildBody(context),
    );
  }

  Widget _buildBody(BuildContext context) {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_loadFailed) {
      return Center(child: Text(context.t.comparison.loadFailed));
    }
    final drafts = _drafts;
    if (drafts.length < 2) {
      return Center(child: Text(context.t.comparison.atLeastTwo));
    }
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 4, 12, 0),
          child: Row(
            children: [
              Expanded(
                child: SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(context.t.comparison.differencesOnly),
                  value: _differencesOnly,
                  onChanged: (value) =>
                      setState(() => _differencesOnly = value),
                ),
              ),
              Expanded(
                child: SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(context.t.comparison.hideAllEmpty),
                  value: _hideAllEmpty,
                  onChanged: (value) => setState(() => _hideAllEmpty = value),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: _ComparisonTable(
                drafts: drafts,
                differencesOnly: _differencesOnly,
                hideAllEmpty: _hideAllEmpty,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _ComparisonTable extends StatelessWidget {
  const _ComparisonTable({
    required this.drafts,
    required this.differencesOnly,
    required this.hideAllEmpty,
  });

  final List<ListingDraft> drafts;
  final bool differencesOnly;
  final bool hideAllEmpty;

  static const double _labelWidth = 132;
  static const double _columnWidth = 160;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: _labelWidth + _columnWidth * drafts.length,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(context),
          const Divider(),
          for (final section in ListingSection.values)
            ..._buildSection(context, section),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(width: _labelWidth),
        for (final draft in drafts)
          SizedBox(
            width: _columnWidth,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
              child: Text(draft.name, style: theme.textTheme.titleMedium),
            ),
          ),
      ],
    );
  }

  List<Widget> _buildSection(BuildContext context, ListingSection section) {
    final visibleRows = [
      for (final row in listingComparisonRowsIn(section))
        if (comparisonRowIsVisible(
          row,
          drafts,
          differencesOnly: differencesOnly,
          hideAllEmpty: hideAllEmpty,
        ))
          row,
    ];
    if (visibleRows.isEmpty) {
      return const [];
    }
    final theme = Theme.of(context);
    return [
      Padding(
        padding: const EdgeInsets.only(top: 12, bottom: 4),
        child: Text(
          listingSectionLabel(section),
          style: theme.textTheme.titleMedium,
        ),
      ),
      for (final row in visibleRows) _buildRow(context, row),
    ];
  }

  Widget _buildRow(BuildContext context, ListingComparisonRow row) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: _labelWidth,
            child: Padding(
              padding: const EdgeInsets.only(right: 8),
              child: Text(
                _comparisonRowLabel(context, row),
                style: theme.textTheme.bodySmall,
              ),
            ),
          ),
          for (final draft in drafts)
            SizedBox(
              width: _columnWidth,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: _ComparisonCell(row: row, draft: draft),
              ),
            ),
        ],
      ),
    );
  }
}

String _comparisonRowLabel(BuildContext context, ListingComparisonRow row) {
  return switch (row.key) {
    monthlyTotalCostRowKey => context.t.listingDetail.monthlyTotalCost,
    firstMonthTotalCostRowKey => context.t.listingDetail.firstMonthTotalCost,
    _ => listingFieldLabel(row.key),
  };
}

class _ComparisonCell extends StatelessWidget {
  const _ComparisonCell({required this.row, required this.draft});

  final ListingComparisonRow row;
  final ListingDraft draft;

  @override
  Widget build(BuildContext context) {
    switch (row.kind) {
      case ListingComparisonRowKind.field:
        final field = row.field!;
        if (field.key == 'address') {
          // 对比表里地址为空统一显示「未定位」。
          final address = draft.address?.trim() ?? '';
          return Text(
            address.isEmpty ? context.t.location.notLocated : address,
          );
        }
        return Text(listingFieldValueText(context, field, draft));
      case ListingComparisonRowKind.sources:
        return _linesOrNotFilled(context, _sourceLines());
      case ListingComparisonRowKind.extraFees:
        return _extraFees(context);
      case ListingComparisonRowKind.appliances:
        return _linesOrNotFilled(context, [
          for (final appliance in draft.appliances)
            if (isApplianceFilled(appliance))
              '${appliance.name.trim()} ×${appliance.quantity}',
        ]);
      case ListingComparisonRowKind.pros:
        return _linesOrNotFilled(context, [
          for (final item in draft.pros)
            if (isShortSentenceFilled(item)) item.trim(),
        ]);
      case ListingComparisonRowKind.cons:
        return _linesOrNotFilled(context, [
          for (final item in draft.cons)
            if (isShortSentenceFilled(item)) item.trim(),
        ]);
      case ListingComparisonRowKind.media:
        return _media(context);
      case ListingComparisonRowKind.monthlyTotalCost:
        return Text(monthlyTotalCostText(context, draft));
      case ListingComparisonRowKind.firstMonthTotalCost:
        return Text(firstMonthTotalCostText(context, draft));
    }
  }

  Widget _linesOrNotFilled(BuildContext context, List<String> lines) {
    if (lines.isEmpty) {
      return Text(context.t.common.notFilled);
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < lines.length; i++)
          Padding(
            padding: EdgeInsets.only(bottom: i == lines.length - 1 ? 0 : 4),
            child: Text(lines[i]),
          ),
      ],
    );
  }

  List<String> _sourceLines() {
    final lines = <String>[];
    for (final source in draft.sources) {
      if (!isListingSourceFilled(source)) {
        continue;
      }
      final platform = source.platform?.trim() ?? '';
      final linkOrNote = source.linkOrNote?.trim() ?? '';
      if (platform.isNotEmpty) {
        lines.add(platform);
      }
      if (linkOrNote.isNotEmpty) {
        lines.add(linkOrNote);
      }
    }
    return lines;
  }

  Widget _extraFees(BuildContext context) {
    final fees = [
      for (final fee in draft.extraFees)
        if (isExtraFeeFilled(fee)) fee,
    ];
    if (fees.isEmpty) {
      return Text(context.t.common.notFilled);
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < fees.length; i++)
          Padding(
            padding: EdgeInsets.only(bottom: i == fees.length - 1 ? 0 : 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  fees[i].name.trim().isEmpty
                      ? context.t.listingDetail.unnamedExtraFee
                      : fees[i].name.trim(),
                ),
                Wrap(
                  spacing: 8,
                  runSpacing: 2,
                  children: [
                    Text(_extraFeeAmount(context, fees[i].amount)),
                    Text(
                      fees[i].period == null
                          ? context.t.common.notFilled
                          : keyedEnumLabel(fees[i].period!),
                    ),
                  ],
                ),
              ],
            ),
          ),
      ],
    );
  }

  String _extraFeeAmount(BuildContext context, double? amount) {
    if (amount == null) {
      return context.t.common.notFilled;
    }
    return '${formatListingNumber(amount)} ${context.t.units.yuan}';
  }

  Widget _media(BuildContext context) {
    final photos = draft.media
        .where((item) => item.kind == MediaKind.photo)
        .length;
    final videos = draft.media
        .where((item) => item.kind == MediaKind.video)
        .length;
    final floorPlans = draft.media
        .where((item) => item.kind == MediaKind.floorPlan)
        .length;
    final parts = <String>[
      if (photos > 0) context.t.comparison.photosCount(count: photos),
      if (videos > 0) context.t.comparison.videosCount(count: videos),
      if (floorPlans > 0)
        context.t.comparison.floorPlansCount(count: floorPlans),
    ];
    return _linesOrNotFilled(context, parts);
  }
}
