import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:roost/data/database/app_database.dart';
import 'package:roost/data/repositories/listing_repository.dart';
import 'package:roost/domain/listing_enums.dart';

void main() {
  late AppDatabase db;
  late ListingRepository repository;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    repository = ListingRepository(db);
  });

  tearDown(() async {
    await db.close();
  });

  Future<void> setUpdatedAt(int id, DateTime updatedAt) async {
    await (db.update(db.listings)..where((table) => table.id.equals(id))).write(
      ListingsCompanion(updatedAt: Value(updatedAt)),
    );
  }

  test('没有房源时所有快捷值为空', () async {
    final values = await repository.getRecentFieldValues();

    expect(values.depositMonths, isEmpty);
    expect(values.paymentCycleMonths, isEmpty);
    expect(values.waterBillingMethods, isEmpty);
    expect(values.waterUnitPrices, isEmpty);
    expect(values.electricityBillingMethods, isEmpty);
    expect(values.electricityUnitPrices, isEmpty);
    expect(values.agencyFeeTypes, isEmpty);
    expect(values.agencyFeeValues, isEmpty);
    expect(values.sourcePlatforms, isEmpty);
  });

  test('按最近更新顺序抽取各字段与来源平台，去重并忽略空值', () async {
    final oldest = await repository.saveListing(
      ListingDraft(
        name: '最早',
        depositMonths: 1,
        paymentCycleMonths: 2,
        waterBillingMethod: BillingMethod.residential,
        waterUnitPrice: 5,
        electricityBillingMethod: BillingMethod.commercial,
        electricityUnitPrice: 1.2,
        agencyFeeType: AgencyFeeType.ratio,
        agencyFeeValue: 0.5,
        sources: [
          ListingSourceDraft(platform: '贝壳'),
          ListingSourceDraft(platform: '豆瓣'),
          ListingSourceDraft(platform: '   ', linkOrNote: '空平台'),
        ],
      ),
    );
    final middle = await repository.saveListing(
      ListingDraft(
        name: '中间',
        depositMonths: 2,
        paymentCycleMonths: 2,
        waterBillingMethod: BillingMethod.commercial,
        waterUnitPrice: 5,
        electricityBillingMethod: BillingMethod.residential,
        electricityUnitPrice: 1,
        agencyFeeType: AgencyFeeType.amount,
        agencyFeeValue: 1000,
        sources: [ListingSourceDraft(platform: '小红书')],
      ),
    );
    final newest = await repository.saveListing(
      ListingDraft(
        name: '最新',
        depositMonths: 2,
        paymentCycleMonths: 3,
        waterBillingMethod: BillingMethod.residential,
        waterUnitPrice: 6,
        electricityBillingMethod: BillingMethod.commercial,
        electricityUnitPrice: 1.5,
        agencyFeeType: AgencyFeeType.ratio,
        agencyFeeValue: 0.5,
        sources: [
          ListingSourceDraft(platform: '贝壳'),
          ListingSourceDraft(platform: '链家'),
        ],
      ),
    );
    await setUpdatedAt(oldest, DateTime(2026, 1, 1));
    await setUpdatedAt(middle, DateTime(2026, 1, 2));
    await setUpdatedAt(newest, DateTime(2026, 1, 3));

    final values = await repository.getRecentFieldValues();

    expect(values.depositMonths, [2, 1]);
    expect(values.paymentCycleMonths, [3, 2]);
    expect(values.waterBillingMethods, [
      BillingMethod.residential,
      BillingMethod.commercial,
    ]);
    expect(values.waterUnitPrices, [6, 5]);
    expect(values.electricityBillingMethods, [
      BillingMethod.commercial,
      BillingMethod.residential,
    ]);
    expect(values.electricityUnitPrices, [1.5, 1, 1.2]);
    expect(values.agencyFeeTypes, [AgencyFeeType.ratio, AgencyFeeType.amount]);
    expect(values.agencyFeeValues, [0.5, 1000]);
    expect(values.sourcePlatforms, ['贝壳', '链家', '小红书', '豆瓣']);
  });

  test('后来重新保存过的旧房源排到最前', () async {
    final first = await repository.saveListing(
      ListingDraft(name: '先存', depositMonths: 1),
    );
    final second = await repository.saveListing(
      ListingDraft(name: '后存', depositMonths: 2),
    );
    await setUpdatedAt(first, DateTime(2026, 1, 1));
    await setUpdatedAt(second, DateTime(2026, 1, 2));

    expect((await repository.getRecentFieldValues()).depositMonths, [2, 1]);

    final draft = (await repository.getListing(first))!.toDraft();
    draft.depositMonths = 4;
    await repository.saveListing(draft);

    expect((await repository.getRecentFieldValues()).depositMonths, [4, 2]);
  });

  test('超过 5 个不同值时全部返回，按最近更新排序', () async {
    for (var i = 1; i <= 7; i++) {
      final id = await repository.saveListing(
        ListingDraft(name: '房源$i', depositMonths: i),
      );
      await setUpdatedAt(id, DateTime(2026, 1, i));
    }

    final values = await repository.getRecentFieldValues();

    expect(values.depositMonths, [7, 6, 5, 4, 3, 2, 1]);
  });
}
