import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:roost/data/repositories/listing_repository.dart';
import 'package:roost/domain/derived_metrics.dart';
import 'package:roost/domain/listing_enums.dart';
import 'package:roost/domain/listing_fields.dart';
import 'package:roost/domain/listing_location.dart';
import 'package:roost/i18n/strings.g.dart';
import 'package:roost/providers.dart';
import 'package:roost/ui/group_labels.dart';
import 'package:roost/ui/listing_enum_labels.dart';
import 'package:roost/ui/listing_field_labels.dart';
import 'package:roost/ui/listing_form_page.dart';
import 'package:roost/ui/listing_value_format.dart';

/// 房源详情页：只读展示五个分区，右上角「编辑」回到表单。
class ListingDetailPage extends ConsumerStatefulWidget {
  const ListingDetailPage({super.key, required this.listingId});

  final int listingId;

  @override
  ConsumerState<ListingDetailPage> createState() => _ListingDetailPageState();
}

class _ListingDetailPageState extends ConsumerState<ListingDetailPage> {
  ListingDetail? _detail;
  bool _loading = true;
  bool _loadFailed = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final detail = await ref
          .read(listingRepositoryProvider)
          .getListing(widget.listingId);
      if (!mounted) {
        return;
      }
      setState(() {
        _detail = detail;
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

  Future<void> _edit(ListingDetail detail) async {
    final saved = await Navigator.of(context).push<bool>(
      MaterialPageRoute<bool>(
        builder: (_) => ListingFormPage(initialDraft: detail.toDraft()),
      ),
    );
    if (saved == true && mounted) {
      await _load();
    }
  }

  @override
  Widget build(BuildContext context) {
    final detail = _detail;
    return Scaffold(
      appBar: AppBar(
        title: Text(context.t.listingDetail.title),
        actions: [
          if (detail != null)
            TextButton(
              onPressed: () => _edit(detail),
              child: Text(context.t.listingDetail.edit),
            ),
        ],
      ),
      body: _buildBody(context),
    );
  }

  Widget _buildBody(BuildContext context) {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_loadFailed) {
      return Center(child: Text(context.t.listingDetail.loadFailed));
    }
    final detail = _detail;
    if (detail == null) {
      return Center(child: Text(context.t.listingDetail.notFound));
    }
    final draft = detail.toDraft();
    return SingleChildScrollView(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: _DetailRow(
                  label: context.t.fields.groups,
                  value: groupNamesLabel([
                    for (final group in detail.groups) group.name,
                  ]),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: _CostMetricsCard(draft: draft),
          ),
          for (final section in ListingSection.values)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: _DetailSection(section: section, draft: draft),
            ),
        ],
      ),
    );
  }
}

/// 详情页顶部的两个派生指标：月均总成本、首月总支出。
class _CostMetricsCard extends StatelessWidget {
  const _CostMetricsCard({required this.draft});

  final ListingDraft draft;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _DetailRow(
              label: context.t.listingDetail.monthlyTotalCost,
              value: _monthlyValue(context),
            ),
            _DetailRow(
              label: context.t.listingDetail.firstMonthTotalCost,
              value: _firstMonthValue(context),
            ),
          ],
        ),
      ),
    );
  }

  String _monthlyValue(BuildContext context) {
    final result = monthlyTotalCost(draft);
    return switch (result) {
      UnavailableTotalCost(:final missing) => _unavailable(context, missing),
      ComputedMonthlyCost(:final amount, :final includesUtilities) =>
        includesUtilities
            ? _money(context, amount)
            : '${_money(context, amount)}（${context.t.listingDetail.utilitiesNotIncluded}）',
      ComputedTotalCost(:final amount) => _money(context, amount),
    };
  }

  String _firstMonthValue(BuildContext context) {
    final result = firstMonthTotalCost(draft);
    return switch (result) {
      UnavailableTotalCost(:final missing) => _unavailable(context, missing),
      ComputedTotalCost(:final amount) => _money(context, amount),
    };
  }

  String _money(BuildContext context, double amount) =>
      '${formatListingMoney(amount)} ${context.t.units.yuan}';

  String _unavailable(BuildContext context, List<MissingCostInput> missing) {
    final items = [for (final gap in missing) _missingText(context, gap)];
    return '${context.t.listingDetail.uncomputable}'
        '（${context.t.listingDetail.missingPrefix}${items.join('、')}）';
  }

  String _missingText(BuildContext context, MissingCostInput gap) {
    return switch (gap) {
      MissingCostField(:final field) => _fieldText(context, field),
      MissingExtraFeeInput(:final name, :final part) => _extraFeeText(
        context,
        name,
        part,
      ),
    };
  }

  String _fieldText(BuildContext context, CostField field) {
    // CostField 的枚举名与字段登记表的键一致。
    return listingFieldLabel(field.name);
  }

  String _extraFeeText(BuildContext context, String? name, ExtraFeePart part) {
    final trimmed = name?.trim() ?? '';
    final feeName = trimmed.isEmpty
        ? context.t.listingDetail.unnamedExtraFee
        : trimmed;
    final partLabel = switch (part) {
      ExtraFeePart.amount => context.t.fields.extraFeeAmount,
      ExtraFeePart.period => context.t.fields.extraFeePeriod,
    };
    return '「$feeName」的$partLabel';
  }
}

class _DetailSection extends StatelessWidget {
  const _DetailSection({required this.section, required this.draft});

  final ListingSection section;
  final ListingDraft draft;

  @override
  Widget build(BuildContext context) {
    final entries = listingSectionEntries(section);
    final fees = [
      for (final fee in draft.extraFees)
        if (isExtraFeeFilled(fee)) fee,
    ];
    final children = <Widget>[
      Text(
        listingSectionLabel(section),
        style: Theme.of(context).textTheme.titleMedium,
      ),
      const SizedBox(height: 8),
    ];
    for (final entry in entries) {
      switch (entry) {
        case ListingFieldEntry(:final field):
          children.add(
            _DetailRow(
              label: listingFieldLabel(field.key),
              value: _fieldValue(context, field),
            ),
          );
        case ListingLocationEntry():
          children.add(_LocationValue(draft: draft));
        case ListingExtraFeesEntry():
          children.add(_ExtraFeesValue(fees: fees));
        case ListingAppliancesEntry():
          children.add(
            _DetailListValue(
              label: listingFieldLabel('appliances'),
              lines: [
                for (final appliance in draft.appliances)
                  if (isApplianceFilled(appliance))
                    '${appliance.name.trim()} ×${appliance.quantity}',
              ],
            ),
          );
        case ListingProsEntry():
          children.add(
            _DetailListValue(
              label: listingFieldLabel('pros'),
              lines: [
                for (final item in draft.pros)
                  if (isShortSentenceFilled(item)) item.trim(),
              ],
            ),
          );
        case ListingConsEntry():
          children.add(
            _DetailListValue(
              label: listingFieldLabel('cons'),
              lines: [
                for (final item in draft.cons)
                  if (isShortSentenceFilled(item)) item.trim(),
              ],
            ),
          );
      }
    }
    if (section == ListingSection.overview) {
      children.add(
        _SourcesValue(
          sources: [
            for (final source in draft.sources)
              if (isListingSourceFilled(source)) source,
          ],
        ),
      );
    }
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: children,
        ),
      ),
    );
  }

  String _fieldValue(BuildContext context, ListingFieldSpec field) {
    final notFilled = context.t.common.notFilled;
    final value = field.read(draft);
    switch (field.kind) {
      case ListingFieldKind.text:
        final text = (value as String?)?.trim() ?? '';
        return text.isEmpty ? notFilled : text;
      case ListingFieldKind.integer:
        if (value == null) {
          return notFilled;
        }
        final unit = listingUnitLabel(field.unitKey);
        return unit == null ? '$value' : '$value $unit';
      case ListingFieldKind.real:
        if (value == null) {
          return notFilled;
        }
        final number = formatListingNumber(value as double);
        final unit = listingUnitLabel(field.unitKey);
        return unit == null ? number : '$number $unit';
      case ListingFieldKind.boolean:
        if (value == null) {
          return notFilled;
        }
        return (value as bool) ? context.t.common.yes : context.t.common.no;
      case ListingFieldKind.date:
        if (value == null) {
          return notFilled;
        }
        return formatListingDate(value as DateTime);
      case ListingFieldKind.enumeration:
        if (value == null) {
          return notFilled;
        }
        return keyedEnumLabel(value as KeyedEnum);
    }
  }
}

/// 详情页只读的地址与定位：未定位、未取得地址、坐标、距离与可展开的完整地址原文。
class _LocationValue extends StatelessWidget {
  const _LocationValue({required this.draft});

  final ListingDraft draft;

  @override
  Widget build(BuildContext context) {
    final status = listingLocationStatus(draft);
    if (status == ListingLocationStatus.notLocated) {
      return _DetailRow(
        label: listingFieldLabel('address'),
        value: context.t.location.notLocated,
      );
    }

    final longitude = draft.longitude!;
    final latitude = draft.latitude!;
    final address = draft.address?.trim() ?? '';
    final fullAddressText = draft.fullAddressText?.trim() ?? '';
    final distance = draft.nearestDoorDistanceMeters;
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _DetailRow(
          label: listingFieldLabel('address'),
          value: status == ListingLocationStatus.addressMissing
              ? context.t.location.addressMissing
              : address,
        ),
        _DetailRow(
          label: listingFieldLabel('longitude'),
          value: formatListingNumber(longitude),
        ),
        _DetailRow(
          label: listingFieldLabel('latitude'),
          value: formatListingNumber(latitude),
        ),
        _DetailRow(
          label: listingFieldLabel('nearestDoorDistanceMeters'),
          value: distance == null
              ? context.t.common.notFilled
              : '$distance ${listingUnitLabel('meter')}',
        ),
        if (addressMayBeInaccurate(distance))
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Text(
              context.t.location.addressMayBeInaccurate,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.error,
              ),
            ),
          ),
        if (fullAddressText.isNotEmpty)
          Theme(
            data: theme.copyWith(dividerColor: Colors.transparent),
            child: ExpansionTile(
              tilePadding: EdgeInsets.zero,
              childrenPadding: const EdgeInsets.only(bottom: 8),
              expandedCrossAxisAlignment: CrossAxisAlignment.start,
              title: Text(
                listingFieldLabel('fullAddressText'),
                style: theme.textTheme.bodySmall,
              ),
              children: [Text(fullAddressText)],
            ),
          ),
      ],
    );
  }
}

class _SourcesValue extends StatelessWidget {
  const _SourcesValue({required this.sources});

  final List<ListingSourceDraft> sources;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              listingFieldLabel('sources'),
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
          Expanded(
            child: sources.isEmpty
                ? Text(context.t.common.notFilled)
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (var i = 0; i < sources.length; i++)
                        Padding(
                          padding: EdgeInsets.only(
                            bottom: i == sources.length - 1 ? 0 : 8,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (sources[i].platform?.trim().isNotEmpty ??
                                  false)
                                Text(sources[i].platform!.trim()),
                              if (sources[i].linkOrNote?.trim().isNotEmpty ??
                                  false)
                                Text(sources[i].linkOrNote!.trim()),
                            ],
                          ),
                        ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}

class _ExtraFeesValue extends StatelessWidget {
  const _ExtraFeesValue({required this.fees});

  final List<ExtraFeeDraft> fees;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              listingFieldLabel('extraFees'),
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
          Expanded(
            child: fees.isEmpty
                ? Text(context.t.common.notFilled)
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (var i = 0; i < fees.length; i++)
                        Padding(
                          padding: EdgeInsets.only(
                            bottom: i == fees.length - 1 ? 0 : 8,
                          ),
                          child: Wrap(
                            spacing: 12,
                            runSpacing: 4,
                            children: [
                              Text(
                                fees[i].name.trim().isEmpty
                                    ? context.t.listingDetail.unnamedExtraFee
                                    : fees[i].name.trim(),
                              ),
                              Text(_amountText(context, fees[i].amount)),
                              Text(
                                fees[i].period == null
                                    ? context.t.common.notFilled
                                    : keyedEnumLabel(fees[i].period!),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  String _amountText(BuildContext context, double? amount) {
    if (amount == null) {
      return context.t.common.notFilled;
    }
    return '${formatListingNumber(amount)} ${context.t.units.yuan}';
  }
}

class _DetailListValue extends StatelessWidget {
  const _DetailListValue({required this.label, required this.lines});

  final String label;
  final List<String> lines;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(label, style: Theme.of(context).textTheme.bodySmall),
          ),
          Expanded(
            child: lines.isEmpty
                ? Text(context.t.common.notFilled)
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (var i = 0; i < lines.length; i++)
                        Padding(
                          padding: EdgeInsets.only(
                            bottom: i == lines.length - 1 ? 0 : 8,
                          ),
                          child: Text(lines[i]),
                        ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(label, style: Theme.of(context).textTheme.bodySmall),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
