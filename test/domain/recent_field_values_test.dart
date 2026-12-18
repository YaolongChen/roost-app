import 'package:flutter_test/flutter_test.dart';
import 'package:roost/domain/listing_enums.dart';
import 'package:roost/domain/recent_field_values.dart';

void main() {
  test('按最近更新顺序抽取快捷值：各字段独立、去重保留首次出现、忽略空值', () {
    final values = extractRecentFieldValues(const [
      RecentListingValues(
        depositMonths: 2,
        paymentCycleMonths: 3,
        waterBillingMethod: BillingMethod.residential,
        waterUnitPrice: 5.5,
        electricityBillingMethod: BillingMethod.commercial,
        electricityUnitPrice: 1.2,
        agencyFeeType: AgencyFeeType.ratio,
        agencyFeeValue: 0.5,
        sourcePlatforms: ['贝壳', ' 贝壳 ', ' 小红书 ', '   ', null],
      ),
      RecentListingValues(
        depositMonths: 1,
        paymentCycleMonths: 3,
        waterBillingMethod: BillingMethod.commercial,
        waterUnitPrice: 5.5,
        electricityBillingMethod: BillingMethod.residential,
        electricityUnitPrice: 1,
        agencyFeeType: AgencyFeeType.amount,
        agencyFeeValue: 1000,
        sourcePlatforms: ['豆瓣'],
      ),
      RecentListingValues(
        depositMonths: 2,
        waterUnitPrice: 6,
        sourcePlatforms: ['贝壳'],
      ),
    ]);

    expect(values.depositMonths, [2, 1]);
    expect(values.paymentCycleMonths, [3]);
    expect(values.waterBillingMethods, [
      BillingMethod.residential,
      BillingMethod.commercial,
    ]);
    expect(values.waterUnitPrices, [5.5, 6]);
    expect(values.electricityBillingMethods, [
      BillingMethod.commercial,
      BillingMethod.residential,
    ]);
    expect(values.electricityUnitPrices, [1.2, 1.0]);
    expect(values.agencyFeeTypes, [AgencyFeeType.ratio, AgencyFeeType.amount]);
    expect(values.agencyFeeValues, [0.5, 1000]);
    expect(values.sourcePlatforms, ['贝壳', '小红书', '豆瓣']);
  });

  test('不设数量上限：超过 5 个不同的值也全部按最近优先保留', () {
    final listings = [
      for (var i = 1; i <= 7; i++)
        RecentListingValues(depositMonths: i, sourcePlatforms: ['平台$i']),
    ];

    final values = extractRecentFieldValues(listings);

    expect(values.depositMonths, [1, 2, 3, 4, 5, 6, 7]);
    expect(values.sourcePlatforms, [
      '平台1',
      '平台2',
      '平台3',
      '平台4',
      '平台5',
      '平台6',
      '平台7',
    ]);
  });

  test('没有历史值时所有快捷值为空', () {
    final empty = extractRecentFieldValues(const []);
    expect(empty.valuesForField('depositMonths'), isEmpty);
    expect(empty.sourcePlatforms, isEmpty);

    final blank = extractRecentFieldValues(const [
      RecentListingValues(sourcePlatforms: ['  ', null]),
    ]);
    expect(blank.depositMonths, isEmpty);
    expect(blank.sourcePlatforms, isEmpty);
  });

  test('来源平台去掉首尾空白后按字面去重，空白平台不算填过', () {
    final values = extractRecentFieldValues(const [
      RecentListingValues(sourcePlatforms: [' 贝壳 ', '贝壳', '  ', '豆瓣']),
      RecentListingValues(sourcePlatforms: ['豆瓣', '贝壳']),
    ]);

    expect(values.sourcePlatforms, ['贝壳', '豆瓣']);
  });

  test('valuesForField 按字段键返回指定字段的快捷值', () {
    const values = RecentFieldValues(
      depositMonths: [2],
      paymentCycleMonths: [3],
      waterBillingMethods: [BillingMethod.residential],
      waterUnitPrices: [5.5],
      electricityBillingMethods: [BillingMethod.commercial],
      electricityUnitPrices: [1.2],
      agencyFeeTypes: [AgencyFeeType.ratio],
      agencyFeeValues: [0.5],
      sourcePlatforms: ['贝壳'],
    );

    expect(values.valuesForField('depositMonths'), [2]);
    expect(values.valuesForField('paymentCycleMonths'), [3]);
    expect(values.valuesForField('waterBillingMethod'), [
      BillingMethod.residential,
    ]);
    expect(values.valuesForField('waterUnitPrice'), [5.5]);
    expect(values.valuesForField('electricityBillingMethod'), [
      BillingMethod.commercial,
    ]);
    expect(values.valuesForField('electricityUnitPrice'), [1.2]);
    expect(values.valuesForField('agencyFeeType'), [AgencyFeeType.ratio]);
    expect(values.valuesForField('agencyFeeValue'), [0.5]);
    expect(values.valuesForField('name'), isEmpty);
  });
}
