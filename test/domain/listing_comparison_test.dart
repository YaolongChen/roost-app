import 'package:flutter_test/flutter_test.dart';
import 'package:roost/domain/listing_comparison.dart';
import 'package:roost/domain/listing_draft.dart';
import 'package:roost/domain/listing_enums.dart';
import 'package:roost/domain/listing_fields.dart';

void main() {
  ListingComparisonRow rowByKey(String key) =>
      listingComparisonRows.firstWhere((row) => row.key == key);

  group('对比表行', () {
    test('从字段登记表生成五个分区的全部字段，并补上来源、清单和派生指标', () {
      final fieldKeys = [
        for (final row in listingComparisonRows)
          if (row.kind == ListingComparisonRowKind.field) row.key,
      ];
      expect(
        fieldKeys,
        unorderedEquals([for (final field in listingFields) field.key]),
      );
      expect(fieldKeys.length, listingFields.length);

      for (final section in ListingSection.values) {
        expect(
          listingComparisonRowsIn(section),
          isNotEmpty,
          reason: '分区 $section 应有对比行',
        );
      }

      final overviewKeys = [
        for (final row in listingComparisonRowsIn(ListingSection.overview))
          row.key,
      ];
      expect(overviewKeys.last, 'sources');

      final costKeys = [
        for (final row in listingComparisonRowsIn(ListingSection.costs))
          row.key,
      ];
      expect(costKeys.take(2), [
        monthlyTotalCostRowKey,
        firstMonthTotalCostRowKey,
      ]);

      final allKeys = {for (final row in listingComparisonRows) row.key};
      expect(
        allKeys,
        containsAll([
          'sources',
          'extraFees',
          'appliances',
          'pros',
          'cons',
          'media',
          monthlyTotalCostRowKey,
          firstMonthTotalCostRowKey,
        ]),
      );
    });

    test('每行都挂在对应分区', () {
      for (final section in ListingSection.values) {
        for (final row in listingComparisonRowsIn(section)) {
          expect(row.section, section, reason: row.key);
        }
      }
    });
  });

  group('全空判定', () {
    test('未填的文本、空清单和空媒体算全空，有默认看房状态不算全空', () {
      final draft = ListingDraft(name: '');
      final rent = rowByKey('monthlyRent');
      expect(comparisonRowIsEmpty(rent, draft), isTrue);
      expect(comparisonRowIsEmpty(rowByKey('address'), draft), isTrue);
      expect(comparisonRowIsEmpty(rowByKey('sources'), draft), isTrue);
      expect(comparisonRowIsEmpty(rowByKey('extraFees'), draft), isTrue);
      expect(comparisonRowIsEmpty(rowByKey('appliances'), draft), isTrue);
      expect(comparisonRowIsEmpty(rowByKey('pros'), draft), isTrue);
      expect(comparisonRowIsEmpty(rowByKey('cons'), draft), isTrue);
      expect(comparisonRowIsEmpty(rowByKey('media'), draft), isTrue);
      // 看房状态读取出来是默认的「待看」，对比表会显示它，不算未填。
      expect(comparisonRowIsEmpty(rowByKey('viewingStatus'), draft), isFalse);
      // 派生指标总会有结果文案（金额或无法计算），不算全空。
      expect(
        comparisonRowIsEmpty(rowByKey(monthlyTotalCostRowKey), draft),
        isFalse,
      );
      expect(
        comparisonRowIsEmpty(rowByKey(firstMonthTotalCostRowKey), draft),
        isFalse,
      );
    });

    test('只有空白内容的清单行也算全空', () {
      final draft = ListingDraft(
        name: '  ',
        sources: [ListingSourceDraft(platform: '  ')],
        extraFees: [ExtraFeeDraft(name: '  ')],
        appliances: [ApplianceDraft(name: '  ')],
        pros: ['  '],
        cons: [''],
      );
      expect(comparisonRowIsEmpty(rowByKey('name'), draft), isTrue);
      expect(comparisonRowIsEmpty(rowByKey('address'), draft), isTrue);
      expect(comparisonRowIsEmpty(rowByKey('sources'), draft), isTrue);
      expect(comparisonRowIsEmpty(rowByKey('extraFees'), draft), isTrue);
      expect(comparisonRowIsEmpty(rowByKey('appliances'), draft), isTrue);
      expect(comparisonRowIsEmpty(rowByKey('pros'), draft), isTrue);
      expect(comparisonRowIsEmpty(rowByKey('cons'), draft), isTrue);
    });

    test('填了任一项就不算全空', () {
      final draft = ListingDraft(
        name: '甲',
        address: '中关村',
        sources: [ListingSourceDraft(platform: '贝壳')],
        extraFees: [ExtraFeeDraft(name: '物业费', amount: 180)],
        appliances: [ApplianceDraft(name: '空调')],
        pros: ['采光好'],
        cons: ['临街'],
        media: [MediaDraft(kind: MediaKind.photo, relativePath: 'media/a.jpg')],
      );
      for (final key in [
        'name',
        'address',
        'sources',
        'extraFees',
        'appliances',
        'pros',
        'cons',
        'media',
      ]) {
        expect(
          comparisonRowIsEmpty(rowByKey(key), draft),
          isFalse,
          reason: key,
        );
      }
    });
  });

  group('差异判定', () {
    test('一方未填也算不同', () {
      final row = rowByKey('monthlyRent');
      final a = ListingDraft(name: '甲', monthlyRent: 5000);
      final b = ListingDraft(name: '乙');
      expect(comparisonRowDiffers(row, [a, b]), isTrue);
      expect(comparisonRowDiffers(row, [a, a]), isFalse);
    });

    test('文本去空白、日期只比日期、数字按数值、枚举按 key 比较', () {
      final a = ListingDraft(
        name: ' 甲 ',
        buildingArea: 68.5,
        viewingDate: DateTime(2026, 3, 1, 9),
        rentalType: RentalType.whole,
      );
      final b = ListingDraft(
        name: '甲',
        buildingArea: 68.5,
        viewingDate: DateTime(2026, 3, 1, 18),
        rentalType: RentalType.whole,
      );
      expect(comparisonRowDiffers(rowByKey('name'), [a, b]), isFalse);
      expect(comparisonRowDiffers(rowByKey('buildingArea'), [a, b]), isFalse);
      expect(comparisonRowDiffers(rowByKey('viewingDate'), [a, b]), isFalse);
      expect(comparisonRowDiffers(rowByKey('rentalType'), [a, b]), isFalse);

      final c = ListingDraft(name: '乙', rentalType: RentalType.shared);
      expect(comparisonRowDiffers(rowByKey('name'), [a, c]), isTrue);
      expect(comparisonRowDiffers(rowByKey('rentalType'), [a, c]), isTrue);
    });

    test('清单类忽略空行，内容不同才算不同', () {
      final base = ListingDraft(
        name: '甲',
        sources: [ListingSourceDraft(platform: '贝壳', linkOrNote: 'A')],
        extraFees: [
          ExtraFeeDraft(name: '物业费', amount: 180, period: FeePeriod.monthly),
        ],
        appliances: [ApplianceDraft(name: '空调', quantity: 2)],
        pros: ['采光好'],
        cons: ['临街'],
        media: [
          MediaDraft(kind: MediaKind.photo, relativePath: 'media/1.jpg'),
          MediaDraft(kind: MediaKind.photo, relativePath: 'media/2.jpg'),
        ],
      );
      final withBlankRows = ListingDraft(
        name: '乙',
        sources: [
          ListingSourceDraft(platform: '贝壳', linkOrNote: 'A'),
          ListingSourceDraft(platform: '  '),
        ],
        extraFees: [
          ExtraFeeDraft(name: '物业费', amount: 180, period: FeePeriod.monthly),
          ExtraFeeDraft(name: ' '),
        ],
        appliances: [
          ApplianceDraft(name: '空调', quantity: 2),
          ApplianceDraft(name: ' '),
        ],
        pros: ['采光好', '  '],
        cons: ['临街'],
        media: [
          MediaDraft(kind: MediaKind.photo, relativePath: 'media/other.jpg'),
          MediaDraft(kind: MediaKind.photo, relativePath: 'media/other2.jpg'),
        ],
      );
      for (final key in [
        'sources',
        'extraFees',
        'appliances',
        'pros',
        'cons',
      ]) {
        expect(
          comparisonRowDiffers(rowByKey(key), [base, withBlankRows]),
          isFalse,
          reason: key,
        );
      }
      // 对比表只显示照片张数：张数相同不算不同。
      expect(
        comparisonRowDiffers(rowByKey('media'), [base, withBlankRows]),
        isFalse,
      );

      final different = ListingDraft(
        name: '丙',
        sources: [ListingSourceDraft(platform: '链家')],
        extraFees: [
          ExtraFeeDraft(name: '物业费', amount: 200, period: FeePeriod.monthly),
        ],
        appliances: [ApplianceDraft(name: '空调', quantity: 1)],
        pros: ['交通方便'],
        cons: ['临街'],
        media: [MediaDraft(kind: MediaKind.photo, relativePath: 'media/1.jpg')],
      );
      expect(
        comparisonRowDiffers(rowByKey('sources'), [base, different]),
        isTrue,
      );
      expect(
        comparisonRowDiffers(rowByKey('extraFees'), [base, different]),
        isTrue,
      );
      expect(
        comparisonRowDiffers(rowByKey('appliances'), [base, different]),
        isTrue,
      );
      expect(comparisonRowDiffers(rowByKey('pros'), [base, different]), isTrue);
      expect(
        comparisonRowDiffers(rowByKey('cons'), [base, different]),
        isFalse,
      );
      expect(
        comparisonRowDiffers(rowByKey('media'), [base, different]),
        isTrue,
      );
    });

    test('派生指标按计算结果、是否含水电和缺项比较', () {
      final complete = ListingDraft(
        name: '甲',
        monthlyRent: 3000,
        depositMonths: 1,
        paymentCycleMonths: 3,
        waterMonthlyEstimate: 60,
        electricityMonthlyEstimate: 180,
      );
      final same = ListingDraft(
        name: '乙',
        monthlyRent: 3000,
        depositMonths: 1,
        paymentCycleMonths: 3,
        waterMonthlyEstimate: 60,
        electricityMonthlyEstimate: 180,
      );
      final noUtilities = ListingDraft(
        name: '丙',
        monthlyRent: 3000,
        depositMonths: 1,
        paymentCycleMonths: 3,
        waterMonthlyEstimate: 60,
      );
      final missingRent = ListingDraft(name: '丁');
      final missingDeposit = ListingDraft(
        name: '戊',
        monthlyRent: 3000,
        paymentCycleMonths: 3,
      );
      expect(
        comparisonRowDiffers(rowByKey(monthlyTotalCostRowKey), [
          complete,
          same,
        ]),
        isFalse,
      );
      expect(
        comparisonRowDiffers(rowByKey(monthlyTotalCostRowKey), [
          complete,
          noUtilities,
        ]),
        isTrue,
      );
      expect(
        comparisonRowDiffers(rowByKey(monthlyTotalCostRowKey), [
          complete,
          missingRent,
        ]),
        isTrue,
      );
      expect(
        comparisonRowDiffers(rowByKey(monthlyTotalCostRowKey), [
          missingRent,
          missingDeposit,
        ]),
        isTrue,
      );

      expect(
        comparisonRowDiffers(rowByKey(firstMonthTotalCostRowKey), [
          complete,
          same,
        ]),
        isFalse,
      );
      expect(
        comparisonRowDiffers(rowByKey(firstMonthTotalCostRowKey), [
          complete,
          noUtilities,
        ]),
        isFalse,
      );
      expect(
        comparisonRowDiffers(rowByKey(firstMonthTotalCostRowKey), [
          missingRent,
          missingDeposit,
        ]),
        isTrue,
      );
    });
  });

  group('显示过滤', () {
    final a = ListingDraft(name: '甲', monthlyRent: 3000, buildingArea: 60);
    final b = ListingDraft(name: '乙', monthlyRent: 3000, buildingArea: 70);
    final emptyRow = rowByKey('floor');
    final sameRow = rowByKey('monthlyRent');
    final differentRow = rowByKey('buildingArea');
    final nameRow = rowByKey('name');

    test('两个开关都关时显示全部行', () {
      for (final row in [emptyRow, sameRow, differentRow, nameRow]) {
        expect(
          comparisonRowIsVisible(
            row,
            [a, b],
            differencesOnly: false,
            hideAllEmpty: false,
          ),
          isTrue,
        );
      }
    });

    test('只看差异只留取值不同的行，一方未填也算不同', () {
      expect(
        comparisonRowIsVisible(
          sameRow,
          [a, b],
          differencesOnly: true,
          hideAllEmpty: false,
        ),
        isFalse,
      );
      expect(
        comparisonRowIsVisible(
          differentRow,
          [a, b],
          differencesOnly: true,
          hideAllEmpty: false,
        ),
        isTrue,
      );
      expect(
        comparisonRowIsVisible(
          emptyRow,
          [a, b],
          differencesOnly: true,
          hideAllEmpty: false,
        ),
        isFalse,
      );
      final c = ListingDraft(
        name: '丙',
        monthlyRent: 3000,
        buildingArea: 60,
        floor: 5,
      );
      expect(
        comparisonRowIsVisible(
          emptyRow,
          [a, c],
          differencesOnly: true,
          hideAllEmpty: false,
        ),
        isTrue,
      );
    });

    test('隐藏全空只留至少一方填了的行', () {
      expect(
        comparisonRowIsVisible(
          emptyRow,
          [a, b],
          differencesOnly: false,
          hideAllEmpty: true,
        ),
        isFalse,
      );
      expect(
        comparisonRowIsVisible(
          sameRow,
          [a, b],
          differencesOnly: false,
          hideAllEmpty: true,
        ),
        isTrue,
      );
      expect(
        comparisonRowIsVisible(
          differentRow,
          [a, b],
          differencesOnly: false,
          hideAllEmpty: true,
        ),
        isTrue,
      );
    });

    test('同时打开时全空行仍然隐藏，同时保留有差异且有值的行', () {
      expect(
        comparisonRowIsVisible(
          emptyRow,
          [a, b],
          differencesOnly: true,
          hideAllEmpty: true,
        ),
        isFalse,
      );
      expect(
        comparisonRowIsVisible(
          sameRow,
          [a, b],
          differencesOnly: true,
          hideAllEmpty: true,
        ),
        isFalse,
      );
      expect(
        comparisonRowIsVisible(
          differentRow,
          [a, b],
          differencesOnly: true,
          hideAllEmpty: true,
        ),
        isTrue,
      );
      final c = ListingDraft(
        name: '丙',
        monthlyRent: 3000,
        buildingArea: 60,
        floor: 5,
      );
      final d = ListingDraft(name: '丁', monthlyRent: 3000, buildingArea: 60);
      expect(
        comparisonRowIsVisible(
          nameRow,
          [a, d],
          differencesOnly: true,
          hideAllEmpty: true,
        ),
        isTrue,
      );
      expect(
        comparisonRowIsVisible(
          emptyRow,
          [a, c],
          differencesOnly: true,
          hideAllEmpty: true,
        ),
        isTrue,
      );
    });
  });
}
