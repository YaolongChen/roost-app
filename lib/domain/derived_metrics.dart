import 'package:roost/domain/listing_draft.dart';
import 'package:roost/domain/listing_enums.dart';

/// 派生指标的计算结果：可计算时给出金额，缺必需输入时给出缺项。
///
/// 领域层不带界面文案；缺项以结构化数据返回，由界面层翻成中文。
sealed class TotalCostResult {
  const TotalCostResult();
}

/// 算出来的金额。
class ComputedTotalCost extends TotalCostResult {
  const ComputedTotalCost(this.amount);

  final double amount;
}

/// 月均总成本算出来了，并说明是否含水电月均估算。
class ComputedMonthlyCost extends ComputedTotalCost {
  const ComputedMonthlyCost(super.amount, {required this.includesUtilities});

  /// 缺水电月均估算时为 false，界面标「未含水电」。
  final bool includesUtilities;
}

/// 缺必需输入，无法计算。
class UnavailableTotalCost extends TotalCostResult {
  const UnavailableTotalCost(this.missing);

  final List<MissingCostInput> missing;
}

/// 缺的一项必需输入。
sealed class MissingCostInput {
  const MissingCostInput();
}

/// 主表上的一个字段缺失。
class MissingCostField extends MissingCostInput {
  const MissingCostField(this.field);

  final CostField field;

  @override
  bool operator ==(Object other) =>
      other is MissingCostField && other.field == field;

  @override
  int get hashCode => field.hashCode;
}

/// 派生公式用到的主表字段。
enum CostField {
  monthlyRent,
  depositMonths,
  paymentCycleMonths,
  agencyFeeType,
  agencyFeeValue,
}

/// 固定费用清单里某一条缺金额或周期。
class MissingExtraFeeInput extends MissingCostInput {
  const MissingExtraFeeInput({
    required this.index,
    required this.name,
    required this.part,
  });

  /// 在固定费用清单里的位置，从 0 开始。
  final int index;

  /// 费用名称快照；没填名称为空。
  final String? name;

  final ExtraFeePart part;

  @override
  bool operator ==(Object other) =>
      other is MissingExtraFeeInput &&
      other.index == index &&
      other.name == name &&
      other.part == part;

  @override
  int get hashCode => Object.hash(index, name, part);
}

enum ExtraFeePart { amount, period }

/// 月均总成本 = 月租 + 固定费用月合计 + 水电月均估算。
///
/// 固定费用月合计 = 每月项金额 + 每季项金额 ÷ 3 + 每年项金额 ÷ 12；一次性项不计入，
/// 所以一次性项缺金额也不影响月均。水费、电费的月均估算任一缺失时，不计入水电，
/// 结果标「未含水电」。
TotalCostResult monthlyTotalCost(ListingDraft draft) {
  final missing = <MissingCostInput>[];
  final rent = draft.monthlyRent;
  if (rent == null) {
    missing.add(const MissingCostField(CostField.monthlyRent));
  }

  final fixedMonthly = _monthlyFixedFees(draft.extraFees, missing);
  if (missing.isNotEmpty) {
    return UnavailableTotalCost(missing);
  }

  final water = draft.waterMonthlyEstimate;
  final electricity = draft.electricityMonthlyEstimate;
  final includesUtilities = water != null && electricity != null;
  final total =
      rent! + fixedMonthly + (includesUtilities ? water + electricity : 0.0);
  return ComputedMonthlyCost(total, includesUtilities: includesUtilities);
}

/// 固定费用月合计；同时把每条缺的必需输入记到 [missing]。
double _monthlyFixedFees(
  List<ExtraFeeDraft> fees,
  List<MissingCostInput> missing,
) {
  var total = 0.0;
  for (var i = 0; i < fees.length; i++) {
    final fee = fees[i];
    final amount = fee.amount;
    final period = fee.period;
    // 一次性项不进月均，不需要金额；周期未知时无法判断是否计入，所以缺周期。
    if (amount == null && period != FeePeriod.oneTime) {
      missing.add(_missingFeePart(i, fee, ExtraFeePart.amount));
    }
    if (period == null) {
      missing.add(_missingFeePart(i, fee, ExtraFeePart.period));
    }
    if (amount != null && period != null) {
      total += _monthlyFeeAmount(amount, period);
    }
  }
  return total;
}

/// 首月总支出 = 首期房租（月租 × 付款周期月数）+ 押金（月租 × 押金月数）+ 中介费 + 首期固定费用。
///
/// 首期固定费用：每项按各自周期付一个周期，无论周期是哪种，一笔都是该条费用的金额
/// 各付一次（一次性项全额），所以只依赖金额、不依赖周期。
/// 中介费留空表示没有；类型和数值只填了一个算缺输入。
TotalCostResult firstMonthTotalCost(ListingDraft draft) {
  final missing = <MissingCostInput>[];
  final rent = draft.monthlyRent;
  if (rent == null) {
    missing.add(const MissingCostField(CostField.monthlyRent));
  }
  final depositMonths = draft.depositMonths;
  if (depositMonths == null) {
    missing.add(const MissingCostField(CostField.depositMonths));
  }
  final paymentCycleMonths = draft.paymentCycleMonths;
  if (paymentCycleMonths == null) {
    missing.add(const MissingCostField(CostField.paymentCycleMonths));
  }

  final agencyFeeType = draft.agencyFeeType;
  final agencyFeeValue = draft.agencyFeeValue;
  if (agencyFeeType != null && agencyFeeValue == null) {
    missing.add(const MissingCostField(CostField.agencyFeeValue));
  }
  if (agencyFeeType == null && agencyFeeValue != null) {
    missing.add(const MissingCostField(CostField.agencyFeeType));
  }

  final firstPeriodFees = _firstPeriodFixedFees(draft.extraFees, missing);
  if (missing.isNotEmpty) {
    return UnavailableTotalCost(missing);
  }

  final agencyFee = switch (agencyFeeType) {
    null => 0.0,
    AgencyFeeType.amount => agencyFeeValue!,
    AgencyFeeType.ratio => rent! * agencyFeeValue!,
  };
  final total =
      rent! * paymentCycleMonths! +
      rent * depositMonths! +
      agencyFee +
      firstPeriodFees;
  return ComputedTotalCost(total);
}

/// 首期固定费用：每条费用的金额各付一次；同时把缺金额的条目记到 [missing]。
double _firstPeriodFixedFees(
  List<ExtraFeeDraft> fees,
  List<MissingCostInput> missing,
) {
  var total = 0.0;
  for (var i = 0; i < fees.length; i++) {
    final fee = fees[i];
    final amount = fee.amount;
    if (amount == null) {
      missing.add(_missingFeePart(i, fee, ExtraFeePart.amount));
    } else {
      total += amount;
    }
  }
  return total;
}

MissingExtraFeeInput _missingFeePart(
  int index,
  ExtraFeeDraft fee,
  ExtraFeePart part,
) {
  return MissingExtraFeeInput(index: index, name: fee.name, part: part);
}

double _monthlyFeeAmount(double amount, FeePeriod period) {
  return switch (period) {
    FeePeriod.monthly => amount,
    FeePeriod.quarterly => amount / 3,
    FeePeriod.yearly => amount / 12,
    FeePeriod.oneTime => 0,
  };
}
