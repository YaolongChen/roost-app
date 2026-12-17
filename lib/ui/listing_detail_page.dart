import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:roost/data/repositories/listing_repository.dart';
import 'package:roost/domain/derived_metrics.dart';
import 'package:roost/domain/listing_enums.dart';
import 'package:roost/domain/listing_fields.dart';
import 'package:roost/i18n/strings.g.dart';
import 'package:roost/providers.dart';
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
        case ListingExtraFeesEntry():
          children.add(_ExtraFeesValue(fees: fees));
        case ListingAppliancesEntry():
          children.add(
            _AppliancesValue(
              appliances: [
                for (final appliance in draft.appliances)
                  if (isApplianceFilled(appliance)) appliance,
              ],
            ),
          );
        case ListingProsEntry():
          children.add(
            _StringListValue(
              label: listingFieldLabel('pros'),
              items: [
                for (final item in draft.pros)
                  if (item.trim().isNotEmpty) item.trim(),
              ],
            ),
          );
        case ListingConsEntry():
          children.add(
            _StringListValue(
              label: listingFieldLabel('cons'),
              items: [
                for (final item in draft.cons)
                  if (item.trim().isNotEmpty) item.trim(),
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

class _AppliancesValue extends StatelessWidget {
  const _AppliancesValue({required this.appliances});

  final List<ApplianceDraft> appliances;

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
              listingFieldLabel('appliances'),
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
          Expanded(
            child: appliances.isEmpty
                ? Text(context.t.common.notFilled)
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (var i = 0; i < appliances.length; i++)
                        Padding(
                          padding: EdgeInsets.only(
                            bottom: i == appliances.length - 1 ? 0 : 8,
                          ),
                          child: Text(
                            '${appliances[i].name.trim()} ×${appliances[i].quantity}',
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

class _StringListValue extends StatelessWidget {
  const _StringListValue({required this.label, required this.items});

  final String label;
  final List<String> items;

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
            child: items.isEmpty
                ? Text(context.t.common.notFilled)
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (var i = 0; i < items.length; i++)
                        Padding(
                          padding: EdgeInsets.only(
                            bottom: i == items.length - 1 ? 0 : 8,
                          ),
                          child: Text(items[i]),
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
