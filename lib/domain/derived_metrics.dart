import 'package:roost/domain/listing_draft.dart';
import 'package:roost/domain/listing_enums.dart';

/// 派生指标的计算结果：可计算时给出金额，缺必需输入时给出缺项。
///
/// 领域层不带界面文案；缺项以结构化数据返回，由界面层翻成中文。
sealed class TotalCostResult {
  const TotalCostResult();
}

/// 算出来了。
class ComputedTotalCost extends TotalCostResult {
  const ComputedTotalCost(this.amount, {this.includesUtilities = true});

  final double amount;

  /// 月均总成本是否含水电月均估算；缺水电估算时为 false，界面标「未含水电」。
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
/// 固定费用月合计 = 每月项金额 + 每季项金额 ÷ 3 + 每年项金额 ÷ 12；一次性项不计入。
/// 水费、电费的月均估算任一缺失时，不计入水电，结果标「未含水电」。
TotalCostResult monthlyTotalCost(ListingDraft draft) {
  final missing = <MissingCostInput>[];
  final rent = draft.monthlyRent;
  if (rent == null) {
    missing.add(const MissingCostField(CostField.monthlyRent));
  }

  var fixedMonthly = 0.0;
  for (var i = 0; i < draft.extraFees.length; i++) {
    final fee = draft.extraFees[i];
    final amount = fee.amount;
    final period = fee.period;
    if (amount == null) {
      missing.add(
        MissingExtraFeeInput(
          index: i,
          name: fee.name,
          part: ExtraFeePart.amount,
        ),
      );
    }
    if (period == null) {
      missing.add(
        MissingExtraFeeInput(
          index: i,
          name: fee.name,
          part: ExtraFeePart.period,
        ),
      );
    }
    if (amount != null && period != null) {
      fixedMonthly += _monthlyFeeAmount(fee);
    }
  }

  if (missing.isNotEmpty) {
    return UnavailableTotalCost(missing);
  }

  final water = draft.waterMonthlyEstimate;
  final electricity = draft.electricityMonthlyEstimate;
  final includesUtilities = water != null && electricity != null;
  final total =
      rent! + fixedMonthly + (includesUtilities ? water + electricity : 0.0);
  return ComputedTotalCost(total, includesUtilities: includesUtilities);
}

/// 首月总支出 = 首期房租（月租 × 付款周期月数）+ 押金（月租 × 押金月数）+ 中介费 + 首期固定费用。
///
/// 首期固定费用：每项按各自周期付一个周期，即每条费用的金额各付一次（一次性项全额）。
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

  var firstPeriodFees = 0.0;
  for (var i = 0; i < draft.extraFees.length; i++) {
    final fee = draft.extraFees[i];
    final amount = fee.amount;
    final period = fee.period;
    if (amount == null) {
      missing.add(
        MissingExtraFeeInput(
          index: i,
          name: fee.name,
          part: ExtraFeePart.amount,
        ),
      );
    }
    if (period == null) {
      missing.add(
        MissingExtraFeeInput(
          index: i,
          name: fee.name,
          part: ExtraFeePart.period,
        ),
      );
    }
    if (amount != null && period != null) {
      firstPeriodFees += amount;
    }
  }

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

double _monthlyFeeAmount(ExtraFeeDraft fee) {
  final amount = fee.amount!;
  return switch (fee.period!) {
    FeePeriod.monthly => amount,
    FeePeriod.quarterly => amount / 3,
    FeePeriod.yearly => amount / 12,
    FeePeriod.oneTime => 0,
  };
}
