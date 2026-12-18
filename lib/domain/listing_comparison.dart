import 'package:roost/domain/derived_metrics.dart';
import 'package:roost/domain/listing_draft.dart';
import 'package:roost/domain/listing_enums.dart';
import 'package:roost/domain/listing_fields.dart';

/// 对比篮最多放 4 套房源。
const int comparisonBasketLimit = 4;

/// 对比表里两个派生指标行的稳定键，界面文案复用详情页的文案键。
const String monthlyTotalCostRowKey = 'monthlyTotalCost';
const String firstMonthTotalCostRowKey = 'firstMonthTotalCost';

/// 对比表里一行的类别。
///
/// 除 [field] 行用字段登记表里的键以外，其余行的稳定键由类别派生（[fixedKey]）。
enum ListingComparisonRowKind {
  field(null),
  sources('sources'),
  extraFees('extraFees'),
  appliances('appliances'),
  pros('pros'),
  cons('cons'),
  media('media'),
  monthlyTotalCost(monthlyTotalCostRowKey),
  firstMonthTotalCost(firstMonthTotalCostRowKey);

  const ListingComparisonRowKind(this.fixedKey);

  /// 固定行键；[field] 行的键来自对应的登记字段。
  final String? fixedKey;
}

/// 对比表里的一行：来自字段登记表的标量字段，或清单类内容/派生指标。
class ListingComparisonRow {
  const ListingComparisonRow({
    required this.key,
    required this.section,
    required this.kind,
    this.field,
  });

  /// 稳定的行键：标量字段与字段登记表一致，清单与派生指标用固定键。
  final String key;
  final ListingSection section;
  final ListingComparisonRowKind kind;

  /// [ListingComparisonRowKind.field] 时对应的登记项。
  final ListingFieldSpec? field;
}

/// 构造固定键的对比行：键由 [ListingComparisonRowKind.fixedKey] 派生。
ListingComparisonRow _fixedRow(
  ListingComparisonRowKind kind,
  ListingSection section,
) {
  return ListingComparisonRow(
    key: kind.fixedKey!,
    section: section,
    kind: kind,
  );
}

/// 五个分区的全部对比行，按分区和展示顺序排列。
List<ListingComparisonRow> listingComparisonRowsIn(ListingSection section) {
  final rows = <ListingComparisonRow>[];
  if (section == ListingSection.costs) {
    for (final kind in const [
      ListingComparisonRowKind.monthlyTotalCost,
      ListingComparisonRowKind.firstMonthTotalCost,
    ]) {
      rows.add(_fixedRow(kind, ListingSection.costs));
    }
  }
  for (final entry in listingSectionEntries(section)) {
    switch (entry) {
      case ListingFieldEntry(:final field):
        rows.add(
          ListingComparisonRow(
            key: field.key,
            section: section,
            kind: ListingComparisonRowKind.field,
            field: field,
          ),
        );
      case ListingLocationEntry():
        // 对比表列出全部字段：把合并展示的地址与定位拆成登记表里的每一项。
        for (final field in listingFieldsIn(section)) {
          if (listingLocationFieldKeys.contains(field.key)) {
            rows.add(
              ListingComparisonRow(
                key: field.key,
                section: section,
                kind: ListingComparisonRowKind.field,
                field: field,
              ),
            );
          }
        }
      case ListingExtraFeesEntry():
        rows.add(
          _fixedRow(ListingComparisonRowKind.extraFees, ListingSection.costs),
        );
      case ListingAppliancesEntry():
        rows.add(
          _fixedRow(
            ListingComparisonRowKind.appliances,
            ListingSection.inspection,
          ),
        );
      case ListingProsEntry():
        rows.add(
          _fixedRow(ListingComparisonRowKind.pros, ListingSection.media),
        );
      case ListingConsEntry():
        rows.add(
          _fixedRow(ListingComparisonRowKind.cons, ListingSection.media),
        );
      case ListingMediaEntry():
        rows.add(
          _fixedRow(ListingComparisonRowKind.media, ListingSection.media),
        );
    }
  }
  if (section == ListingSection.overview) {
    // 房源来源不在 listingSectionEntries 里，像详情页和表单那样补在分区末尾。
    rows.add(
      _fixedRow(ListingComparisonRowKind.sources, ListingSection.overview),
    );
  }
  return rows;
}

/// 全部五个分区的对比行，按界面分区顺序排列。
final List<ListingComparisonRow> listingComparisonRows = List.unmodifiable([
  for (final section in ListingSection.values)
    ...listingComparisonRowsIn(section),
]);

/// 这一行在这份草稿上是否未填（列表类先过滤空行；派生指标总有结果文案）。
///
/// 直接看归一化后的取值：空值或空清单算未填；媒体没有条目时取值也是空。
bool comparisonRowIsEmpty(ListingComparisonRow row, ListingDraft draft) {
  final value = comparisonRowValue(row, draft);
  return value == null || (value is List && value.isEmpty);
}

/// 这一行在所选房源之间是否有差异；一方未填也算不同。
bool comparisonRowDiffers(ListingComparisonRow row, List<ListingDraft> drafts) {
  if (drafts.length < 2) {
    return false;
  }
  final first = comparisonRowValue(row, drafts.first);
  for (var i = 1; i < drafts.length; i++) {
    if (!_deepEquals(first, comparisonRowValue(row, drafts[i]))) {
      return true;
    }
  }
  return false;
}

/// 这一行在当前两个开关下是否显示。
///
/// 「隐藏全空」先隐藏所有房源都未填的行；「只看差异」再隐藏取值都相同的行。
/// 两个同时打开时，全空行仍然隐藏。
bool comparisonRowIsVisible(
  ListingComparisonRow row,
  List<ListingDraft> drafts, {
  required bool differencesOnly,
  required bool hideAllEmpty,
}) {
  if (hideAllEmpty &&
      drafts.every((draft) => comparisonRowIsEmpty(row, draft))) {
    return false;
  }
  if (differencesOnly && !comparisonRowDiffers(row, drafts)) {
    return false;
  }
  return true;
}

/// 归一化后的取值，只用于判断两套房源这一行是否相同。
Object? comparisonRowValue(ListingComparisonRow row, ListingDraft draft) {
  return switch (row.kind) {
    ListingComparisonRowKind.field => _fieldValue(row.field!, draft),
    ListingComparisonRowKind.sources => [
      for (final source in draft.sources)
        if (isListingSourceFilled(source))
          [_trimmedOrNull(source.platform), _trimmedOrNull(source.linkOrNote)],
    ],
    ListingComparisonRowKind.extraFees => [
      for (final fee in draft.extraFees)
        if (isExtraFeeFilled(fee))
          [fee.name.trim(), fee.amount, fee.period?.key],
    ],
    ListingComparisonRowKind.appliances => [
      for (final appliance in draft.appliances)
        if (isApplianceFilled(appliance))
          [appliance.name.trim(), appliance.quantity],
    ],
    ListingComparisonRowKind.pros => [
      for (final item in draft.pros)
        if (isShortSentenceFilled(item)) item.trim(),
    ],
    ListingComparisonRowKind.cons => [
      for (final item in draft.cons)
        if (isShortSentenceFilled(item)) item.trim(),
    ],
    ListingComparisonRowKind.media =>
      draft.media.isEmpty
          ? null
          : [
              for (final kind in MediaKind.values)
                comparisonMediaCount(draft, kind),
            ],
    ListingComparisonRowKind.monthlyTotalCost => _costValue(
      monthlyTotalCost(draft),
    ),
    ListingComparisonRowKind.firstMonthTotalCost => _costValue(
      firstMonthTotalCost(draft),
    ),
  };
}

Object? _fieldValue(ListingFieldSpec field, ListingDraft draft) {
  final value = field.read(draft);
  if (value == null) {
    return null;
  }
  return switch (field.kind) {
    ListingFieldKind.text => _trimmedOrNull(value as String?),
    ListingFieldKind.integer => value,
    ListingFieldKind.real => value,
    ListingFieldKind.boolean => value,
    ListingFieldKind.date => [(value as DateTime).year, value.month, value.day],
    ListingFieldKind.enumeration => (value as KeyedEnum).key,
  };
}

String? _trimmedOrNull(String? text) {
  final trimmed = text?.trim() ?? '';
  return trimmed.isEmpty ? null : trimmed;
}

/// 对比表媒体行里某一种媒体的数量；界面显示与差异判定共用。
int comparisonMediaCount(ListingDraft draft, MediaKind kind) =>
    draft.media.where((media) => media.kind == kind).length;

List<Object?> _costValue(TotalCostResult result) {
  return switch (result) {
    UnavailableTotalCost(:final missing) => [
      'unavailable',
      [for (final gap in missing) _missingValue(gap)],
    ],
    ComputedMonthlyCost(:final amount, :final includesUtilities) => [
      'monthly',
      _roundedAmount(amount),
      includesUtilities,
    ],
    ComputedTotalCost(:final amount) => ['computed', _roundedAmount(amount)],
  };
}

double _roundedAmount(double amount) => (amount * 100).roundToDouble() / 100;

Object _missingValue(MissingCostInput gap) {
  return switch (gap) {
    MissingCostField(:final field) => ['field', field.name],
    MissingExtraFeeInput(:final name, :final part) => [
      'extraFee',
      _trimmedOrNull(name) ?? '',
      part.name,
    ],
  };
}

bool _deepEquals(Object? a, Object? b) {
  if (identical(a, b)) {
    return true;
  }
  if (a is List && b is List) {
    if (a.length != b.length) {
      return false;
    }
    for (var i = 0; i < a.length; i++) {
      if (!_deepEquals(a[i], b[i])) {
        return false;
      }
    }
    return true;
  }
  return a == b;
}
