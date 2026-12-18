import 'package:roost/domain/listing_enums.dart';

/// 参与「最近用过的值」快捷选择的标量字段键（来源平台在来源行内单独处理）。
const Set<String> recentFieldValueKeys = {
  'depositMonths',
  'paymentCycleMonths',
  'waterBillingMethod',
  'waterUnitPrice',
  'electricityBillingMethod',
  'electricityUnitPrice',
  'agencyFeeType',
  'agencyFeeValue',
};

/// 一条房源里参与快捷值抽取的字段快照。
///
/// 由数据层从最近更新的房源按顺序构造；这里只保留目标字段，方便纯函数测试。
class RecentListingValues {
  const RecentListingValues({
    this.depositMonths,
    this.paymentCycleMonths,
    this.waterBillingMethod,
    this.waterUnitPrice,
    this.electricityBillingMethod,
    this.electricityUnitPrice,
    this.agencyFeeType,
    this.agencyFeeValue,
    this.sourcePlatforms = const <String?>[],
  });

  final int? depositMonths;
  final int? paymentCycleMonths;
  final BillingMethod? waterBillingMethod;
  final double? waterUnitPrice;
  final BillingMethod? electricityBillingMethod;
  final double? electricityUnitPrice;
  final AgencyFeeType? agencyFeeType;
  final double? agencyFeeValue;

  /// 这条房源的来源平台，按来源条目的顺序排列。
  final List<String?> sourcePlatforms;
}

/// 录入表单的「最近用过的值」：从最近更新的房源里已经填过的值抽取而来。
///
/// 每个列表都按最近使用的先后排列，已去重，不设数量上限。
class RecentFieldValues {
  const RecentFieldValues({
    this.depositMonths = const [],
    this.paymentCycleMonths = const [],
    this.waterBillingMethods = const [],
    this.waterUnitPrices = const [],
    this.electricityBillingMethods = const [],
    this.electricityUnitPrices = const [],
    this.agencyFeeTypes = const [],
    this.agencyFeeValues = const [],
    this.sourcePlatforms = const [],
  });

  static const RecentFieldValues empty = RecentFieldValues();

  final List<int> depositMonths;
  final List<int> paymentCycleMonths;
  final List<BillingMethod> waterBillingMethods;
  final List<double> waterUnitPrices;
  final List<BillingMethod> electricityBillingMethods;
  final List<double> electricityUnitPrices;
  final List<AgencyFeeType> agencyFeeTypes;
  final List<double> agencyFeeValues;

  /// 来源清单里「平台」的快捷值。
  final List<String> sourcePlatforms;

  /// 按字段登记表的键取标量字段的快捷值；不是快捷值字段时返回空列表。
  List<Object> valuesForField(String key) => switch (key) {
    'depositMonths' => depositMonths,
    'paymentCycleMonths' => paymentCycleMonths,
    'waterBillingMethod' => waterBillingMethods,
    'waterUnitPrice' => waterUnitPrices,
    'electricityBillingMethod' => electricityBillingMethods,
    'electricityUnitPrice' => electricityUnitPrices,
    'agencyFeeType' => agencyFeeTypes,
    'agencyFeeValue' => agencyFeeValues,
    _ => const <Object>[],
  };
}

/// 从按最近更新排序的房源快照里抽取每个字段的快捷值。
///
/// 规则：
/// - 房源按最近更新在前传入；同一房源内来源平台按来源顺序传入。
/// - 每个字段独立抽取：从最近的房源开始，跳过没填的值，同一个值只保留第一次出现。
/// - 不设数量上限：出现过的不同值都保留，按最近使用排序。
/// - 来源平台去掉首尾空白后按字面比较去重；空白平台不算填过。
RecentFieldValues extractRecentFieldValues(
  Iterable<RecentListingValues> listingsByRecency,
) {
  final depositMonths = <int>[];
  final paymentCycleMonths = <int>[];
  final waterBillingMethods = <BillingMethod>[];
  final waterUnitPrices = <double>[];
  final electricityBillingMethods = <BillingMethod>[];
  final electricityUnitPrices = <double>[];
  final agencyFeeTypes = <AgencyFeeType>[];
  final agencyFeeValues = <double>[];
  final sourcePlatforms = <String>[];

  for (final listing in listingsByRecency) {
    _addRecent(depositMonths, listing.depositMonths);
    _addRecent(paymentCycleMonths, listing.paymentCycleMonths);
    _addRecent(waterBillingMethods, listing.waterBillingMethod);
    _addRecent(waterUnitPrices, listing.waterUnitPrice);
    _addRecent(electricityBillingMethods, listing.electricityBillingMethod);
    _addRecent(electricityUnitPrices, listing.electricityUnitPrice);
    _addRecent(agencyFeeTypes, listing.agencyFeeType);
    _addRecent(agencyFeeValues, listing.agencyFeeValue);
    for (final platform in listing.sourcePlatforms) {
      final trimmed = platform?.trim() ?? '';
      if (trimmed.isNotEmpty) {
        _addRecent(sourcePlatforms, trimmed);
      }
    }
  }

  return RecentFieldValues(
    depositMonths: List.unmodifiable(depositMonths),
    paymentCycleMonths: List.unmodifiable(paymentCycleMonths),
    waterBillingMethods: List.unmodifiable(waterBillingMethods),
    waterUnitPrices: List.unmodifiable(waterUnitPrices),
    electricityBillingMethods: List.unmodifiable(electricityBillingMethods),
    electricityUnitPrices: List.unmodifiable(electricityUnitPrices),
    agencyFeeTypes: List.unmodifiable(agencyFeeTypes),
    agencyFeeValues: List.unmodifiable(agencyFeeValues),
    sourcePlatforms: List.unmodifiable(sourcePlatforms),
  );
}

void _addRecent<T>(List<T> values, T? value) {
  if (value == null || values.contains(value)) {
    return;
  }
  values.add(value);
}
