import 'package:flutter_test/flutter_test.dart';
import 'package:roost/domain/derived_metrics.dart';
import 'package:roost/domain/listing_draft.dart';
import 'package:roost/domain/listing_enums.dart';

void main() {
  test('月均总成本 = 月租 + 固定费用月合计 + 水电月均估算，一次性费用不进月均', () {
    final draft = ListingDraft(
      name: '阳光里两居',
      monthlyRent: 5000,
      waterMonthlyEstimate: 60,
      electricityMonthlyEstimate: 180,
      extraFees: [
        ExtraFeeDraft(name: '物业费', amount: 150, period: FeePeriod.monthly),
        ExtraFeeDraft(name: '网费', amount: 300, period: FeePeriod.quarterly),
        ExtraFeeDraft(name: '取暖费', amount: 2400, period: FeePeriod.yearly),
        ExtraFeeDraft(name: '宽带初装', amount: 500, period: FeePeriod.oneTime),
      ],
    );

    final result = monthlyTotalCost(draft);

    expect(result, isA<ComputedMonthlyCost>());
    final computed = result as ComputedMonthlyCost;
    expect(computed.amount, closeTo(5690, 1e-9));
    expect(computed.includesUtilities, isTrue);
  });

  test('首月总支出 = 首期房租 + 押金 + 中介费 + 首期固定费用（每项按各自周期付一个周期）', () {
    final draft = ListingDraft(
      name: '阳光里两居',
      monthlyRent: 5000,
      depositMonths: 1,
      paymentCycleMonths: 3,
      agencyFeeType: AgencyFeeType.ratio,
      agencyFeeValue: 0.5,
      extraFees: [
        ExtraFeeDraft(name: '物业费', amount: 150, period: FeePeriod.monthly),
        ExtraFeeDraft(name: '网费', amount: 300, period: FeePeriod.quarterly),
        ExtraFeeDraft(name: '取暖费', amount: 2400, period: FeePeriod.yearly),
        ExtraFeeDraft(name: '宽带初装', amount: 500, period: FeePeriod.oneTime),
      ],
    );

    final result = firstMonthTotalCost(draft);

    expect(result, isA<ComputedTotalCost>());
    expect((result as ComputedTotalCost).amount, closeTo(25850, 1e-9));
  });

  test('缺月租时月均总成本无法计算，并注明缺月租', () {
    final draft = ListingDraft(
      name: '没有月租',
      waterMonthlyEstimate: 60,
      electricityMonthlyEstimate: 180,
    );

    final result = monthlyTotalCost(draft);

    expect(result, isA<UnavailableTotalCost>());
    expect((result as UnavailableTotalCost).missing, [
      const MissingCostField(CostField.monthlyRent),
    ]);
  });

  test('水费或电费月均估算任一缺失时，月均总成本不含水电并标未含水电', () {
    final waterOnly = monthlyTotalCost(
      ListingDraft(name: '只有水费估算', monthlyRent: 5000, waterMonthlyEstimate: 60),
    );
    expect(waterOnly, isA<ComputedMonthlyCost>());
    final waterComputed = waterOnly as ComputedMonthlyCost;
    expect(waterComputed.amount, closeTo(5000, 1e-9));
    expect(waterComputed.includesUtilities, isFalse);

    final electricityOnly = monthlyTotalCost(
      ListingDraft(
        name: '只有电费估算',
        monthlyRent: 5000,
        electricityMonthlyEstimate: 180,
      ),
    );
    expect(electricityOnly, isA<ComputedMonthlyCost>());
    final electricityComputed = electricityOnly as ComputedMonthlyCost;
    expect(electricityComputed.amount, closeTo(5000, 1e-9));
    expect(electricityComputed.includesUtilities, isFalse);

    final both = monthlyTotalCost(
      ListingDraft(
        name: '水电都有估算',
        monthlyRent: 5000,
        waterMonthlyEstimate: 60,
        electricityMonthlyEstimate: 180,
      ),
    );
    expect(both, isA<ComputedMonthlyCost>());
    final bothComputed = both as ComputedMonthlyCost;
    expect(bothComputed.amount, closeTo(5240, 1e-9));
    expect(bothComputed.includesUtilities, isTrue);
  });

  test('固定费用缺金额或周期时无法计算，并注明是哪一条缺什么', () {
    final draft = ListingDraft(
      name: '费用不全',
      monthlyRent: 5000,
      depositMonths: 1,
      paymentCycleMonths: 3,
      extraFees: [
        ExtraFeeDraft(name: '物业费', amount: 150),
        ExtraFeeDraft(name: '网费', period: FeePeriod.monthly),
        ExtraFeeDraft(name: '取暖费'),
      ],
    );
    final expectedMonthlyMissing = [
      const MissingExtraFeeInput(
        index: 0,
        name: '物业费',
        part: ExtraFeePart.period,
      ),
      const MissingExtraFeeInput(
        index: 1,
        name: '网费',
        part: ExtraFeePart.amount,
      ),
      const MissingExtraFeeInput(
        index: 2,
        name: '取暖费',
        part: ExtraFeePart.amount,
      ),
      const MissingExtraFeeInput(
        index: 2,
        name: '取暖费',
        part: ExtraFeePart.period,
      ),
    ];

    final monthly = monthlyTotalCost(draft);
    expect(monthly, isA<UnavailableTotalCost>());
    expect((monthly as UnavailableTotalCost).missing, expectedMonthlyMissing);

    // 首月总支出只看固定费用的金额，不看周期：物业费有金额，网费和取暖费缺金额。
    final firstMonth = firstMonthTotalCost(draft);
    expect(firstMonth, isA<UnavailableTotalCost>());
    expect((firstMonth as UnavailableTotalCost).missing, [
      const MissingExtraFeeInput(
        index: 1,
        name: '网费',
        part: ExtraFeePart.amount,
      ),
      const MissingExtraFeeInput(
        index: 2,
        name: '取暖费',
        part: ExtraFeePart.amount,
      ),
    ]);
  });

  test('一次性费用没有金额时，月均总成本照样能算，首月总支出缺金额', () {
    final draft = ListingDraft(
      name: '一次性费用缺金额',
      monthlyRent: 3000,
      depositMonths: 1,
      paymentCycleMonths: 3,
      waterMonthlyEstimate: 60,
      electricityMonthlyEstimate: 180,
      extraFees: [ExtraFeeDraft(name: '宽带初装', period: FeePeriod.oneTime)],
    );

    final monthly = monthlyTotalCost(draft);
    expect(monthly, isA<ComputedMonthlyCost>());
    final computed = monthly as ComputedMonthlyCost;
    expect(computed.amount, closeTo(3240, 1e-9));
    expect(computed.includesUtilities, isTrue);

    final firstMonth = firstMonthTotalCost(draft);
    expect(firstMonth, isA<UnavailableTotalCost>());
    expect((firstMonth as UnavailableTotalCost).missing, [
      const MissingExtraFeeInput(
        index: 0,
        name: '宽带初装',
        part: ExtraFeePart.amount,
      ),
    ]);
  });

  test('首月总支出只看固定费用金额，不依赖周期；月均总成本缺周期时无法计算', () {
    final draft = ListingDraft(
      name: '费用缺周期',
      monthlyRent: 5000,
      depositMonths: 1,
      paymentCycleMonths: 3,
      extraFees: [ExtraFeeDraft(name: '物业费', amount: 150)],
    );

    final firstMonth = firstMonthTotalCost(draft);
    expect(firstMonth, isA<ComputedTotalCost>());
    expect((firstMonth as ComputedTotalCost).amount, closeTo(20150, 1e-9));

    final monthly = monthlyTotalCost(draft);
    expect(monthly, isA<UnavailableTotalCost>());
    expect((monthly as UnavailableTotalCost).missing, [
      const MissingExtraFeeInput(
        index: 0,
        name: '物业费',
        part: ExtraFeePart.period,
      ),
    ]);
  });

  test('首月总支出缺押金月数或付款周期月数时无法计算，并注明缺项', () {
    final result = firstMonthTotalCost(
      ListingDraft(name: '没有付款方式', monthlyRent: 5000),
    );

    expect(result, isA<UnavailableTotalCost>());
    expect((result as UnavailableTotalCost).missing, [
      const MissingCostField(CostField.depositMonths),
      const MissingCostField(CostField.paymentCycleMonths),
    ]);
  });

  test('中介费类型和数值只填了一个时无法计算，留空表示没有', () {
    final missingValue = firstMonthTotalCost(
      ListingDraft(
        name: '中介费缺数值',
        monthlyRent: 5000,
        depositMonths: 1,
        paymentCycleMonths: 3,
        agencyFeeType: AgencyFeeType.ratio,
      ),
    );
    expect(missingValue, isA<UnavailableTotalCost>());
    expect((missingValue as UnavailableTotalCost).missing, [
      const MissingCostField(CostField.agencyFeeValue),
    ]);

    final missingType = firstMonthTotalCost(
      ListingDraft(
        name: '中介费缺类型',
        monthlyRent: 5000,
        depositMonths: 1,
        paymentCycleMonths: 3,
        agencyFeeValue: 0.5,
      ),
    );
    expect(missingType, isA<UnavailableTotalCost>());
    expect((missingType as UnavailableTotalCost).missing, [
      const MissingCostField(CostField.agencyFeeType),
    ]);

    final none = firstMonthTotalCost(
      ListingDraft(
        name: '没有中介费',
        monthlyRent: 5000,
        depositMonths: 1,
        paymentCycleMonths: 3,
      ),
    );
    expect(none, isA<ComputedTotalCost>());
    expect((none as ComputedTotalCost).amount, closeTo(20000, 1e-9));
  });

  test('中介费是金额时只加进首月总支出，不摊进月均总成本', () {
    final draft = ListingDraft(
      name: '中介费单独算',
      monthlyRent: 5000,
      depositMonths: 1,
      paymentCycleMonths: 3,
      waterMonthlyEstimate: 60,
      electricityMonthlyEstimate: 180,
      agencyFeeType: AgencyFeeType.amount,
      agencyFeeValue: 1000,
    );

    final monthly = monthlyTotalCost(draft);
    expect((monthly as ComputedTotalCost).amount, closeTo(5240, 1e-9));

    final firstMonth = firstMonthTotalCost(draft);
    expect((firstMonth as ComputedTotalCost).amount, closeTo(21000, 1e-9));
  });
}
