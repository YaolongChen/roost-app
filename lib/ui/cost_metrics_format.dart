import 'package:material_ui/material_ui.dart';
import 'package:roost/domain/derived_metrics.dart';
import 'package:roost/domain/listing_draft.dart';
import 'package:roost/i18n/strings.g.dart';
import 'package:roost/ui/listing_field_labels.dart';
import 'package:roost/ui/listing_value_format.dart';

/// 月均总成本的显示文本，详情页与对比表共用，缺项与金额规则一致。
String monthlyTotalCostText(BuildContext context, ListingDraft draft) {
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

/// 首月总支出的显示文本，详情页与对比表共用，缺项与金额规则一致。
String firstMonthTotalCostText(BuildContext context, ListingDraft draft) {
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
    MissingCostField(:final field) => listingFieldLabel(field.name),
    MissingExtraFeeInput(:final name, :final part) => _extraFeeText(
      context,
      name,
      part,
    ),
  };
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
