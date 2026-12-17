import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:roost/data/database/app_database.dart';
import 'package:roost/data/repositories/listing_repository.dart';
import 'package:roost/domain/listing_enums.dart';
import 'package:roost/domain/listing_group_filter.dart';
import 'package:roost/domain/listing_query.dart';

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

  /// 直接写一条房源并指定更新时间。
  ///
  /// 更新时间在库里只存到秒，同一秒内的保存分不出先后；需要控制先后时用这个夹具。
  Future<int> insertWithUpdatedAt(
    String name,
    DateTime updatedAt, {
    double? monthlyRent,
  }) {
    return db
        .into(db.listings)
        .insert(
          ListingsCompanion.insert(
            name: name,
            createdAt: updatedAt,
            updatedAt: updatedAt,
            monthlyRent: Value(monthlyRent),
          ),
        );
  }

  Future<List<String>> names(ListingQuery query) async {
    final listings = await repository.watchListings(query).first;
    return [for (final listing in listings) listing.name];
  }

  test('搜索按名称和地址匹配，忽略首尾空白，不搜的房源不出现', () async {
    await repository.saveListing(
      ListingDraft(
        name: '阳光里两居',
        address: '北京市海淀区中关村大街 1 号',
        longitude: 116.3168,
        latitude: 39.9839,
      ),
    );
    await repository.saveListing(
      ListingDraft(
        name: '朝阳一居',
        address: '北京市朝阳区建国路 2 号',
        longitude: 116.4605,
        latitude: 39.9087,
      ),
    );
    await repository.saveListing(ListingDraft(name: '还没定位的房源'));

    expect(await names(const ListingQuery(search: '阳光')), ['阳光里两居']);
    expect(await names(const ListingQuery(search: '中关村')), ['阳光里两居']);
    expect(await names(const ListingQuery(search: '  朝阳  ')), ['朝阳一居']);
    expect(await names(const ListingQuery(search: '北京')), ['朝阳一居', '阳光里两居']);
    expect(await names(const ListingQuery(search: '不存在')), isEmpty);
    expect(await names(const ListingQuery()), ['还没定位的房源', '朝阳一居', '阳光里两居']);
  });

  test('默认按最近更新排序，再次保存的房源排到最前', () async {
    final first = await insertWithUpdatedAt('甲', DateTime(2026, 3, 1));
    await insertWithUpdatedAt('乙', DateTime(2026, 3, 2));
    await insertWithUpdatedAt('丙', DateTime(2026, 3, 3));

    expect(await names(const ListingQuery()), ['丙', '乙', '甲']);

    await repository.saveListing(ListingDraft(id: first, name: '甲（改过）'));

    expect(await names(const ListingQuery()), ['甲（改过）', '丙', '乙']);
  });

  test('四种排序默认从高到低（看房日期从近到远），空值排在最后', () async {
    await repository.saveListing(
      ListingDraft(
        name: '甲',
        monthlyRent: 3000,
        overallRating: 9,
        buildingArea: 80,
        viewingDate: DateTime(2026, 3, 1),
      ),
    );
    await repository.saveListing(
      ListingDraft(
        name: '乙',
        monthlyRent: 5000,
        overallRating: 7,
        buildingArea: 60,
        viewingDate: DateTime(2026, 3, 10),
      ),
    );
    await repository.saveListing(
      ListingDraft(
        name: '丙',
        monthlyRent: 4000,
        overallRating: 8,
        buildingArea: 70,
        viewingDate: DateTime(2026, 2, 20),
      ),
    );
    await repository.saveListing(ListingDraft(name: '丁（都没填）'));

    expect(await names(const ListingQuery(sort: ListingSort.monthlyRent)), [
      '乙',
      '丙',
      '甲',
      '丁（都没填）',
    ]);
    expect(await names(const ListingQuery(sort: ListingSort.overallRating)), [
      '甲',
      '丙',
      '乙',
      '丁（都没填）',
    ]);
    expect(await names(const ListingQuery(sort: ListingSort.buildingArea)), [
      '甲',
      '丙',
      '乙',
      '丁（都没填）',
    ]);
    expect(await names(const ListingQuery(sort: ListingSort.viewingDate)), [
      '乙',
      '甲',
      '丙',
      '丁（都没填）',
    ]);
  });

  test('切换方向后从低到高（看房日期从远到近），空值仍然排在最后', () async {
    await repository.saveListing(
      ListingDraft(
        name: '甲',
        monthlyRent: 3000,
        overallRating: 9,
        buildingArea: 80,
        viewingDate: DateTime(2026, 3, 1),
      ),
    );
    await repository.saveListing(
      ListingDraft(
        name: '乙',
        monthlyRent: 5000,
        overallRating: 7,
        buildingArea: 60,
        viewingDate: DateTime(2026, 3, 10),
      ),
    );
    await repository.saveListing(ListingDraft(name: '丙（都没填）'));

    expect(
      await names(
        const ListingQuery(sort: ListingSort.monthlyRent, descending: false),
      ),
      ['甲', '乙', '丙（都没填）'],
    );
    expect(
      await names(
        const ListingQuery(sort: ListingSort.overallRating, descending: false),
      ),
      ['乙', '甲', '丙（都没填）'],
    );
    expect(
      await names(
        const ListingQuery(sort: ListingSort.buildingArea, descending: false),
      ),
      ['乙', '甲', '丙（都没填）'],
    );
    expect(
      await names(
        const ListingQuery(sort: ListingSort.viewingDate, descending: false),
      ),
      ['甲', '乙', '丙（都没填）'],
    );
  });

  test('排序字段相同时，最近更新的排在前面', () async {
    final first = await insertWithUpdatedAt(
      '甲',
      DateTime(2026, 3, 1),
      monthlyRent: 4000,
    );
    await insertWithUpdatedAt('乙', DateTime(2026, 3, 2), monthlyRent: 4000);

    expect(await names(const ListingQuery(sort: ListingSort.monthlyRent)), [
      '乙',
      '甲',
    ]);

    await repository.saveListing(
      ListingDraft(id: first, name: '甲（改过）', monthlyRent: 4000),
    );

    expect(await names(const ListingQuery(sort: ListingSort.monthlyRent)), [
      '甲（改过）',
      '乙',
    ]);
  });

  test('搜索词里的 % 和 _ 按字面匹配，不当通配符', () async {
    await repository.saveListing(ListingDraft(name: '月租 50% 折扣'));
    await repository.saveListing(ListingDraft(name: '月租 5000 元'));
    await repository.saveListing(ListingDraft(name: 'A_B 户型'));
    await repository.saveListing(ListingDraft(name: 'AXB 户型'));

    expect(await names(const ListingQuery(search: '50%')), ['月租 50% 折扣']);
    expect(await names(const ListingQuery(search: 'A_B')), ['A_B 户型']);
  });

  test('分组筛选：多选是并集，「未分组」可以和分组一起选', () async {
    final haidian = await repository.createGroup('海淀');
    final chaoyang = await repository.createGroup('朝阳');
    await repository.saveListing(
      ListingDraft(name: '两套都进', groupIds: [haidian, chaoyang]),
    );
    await repository.saveListing(
      ListingDraft(name: '只进海淀', groupIds: [haidian]),
    );
    await repository.saveListing(ListingDraft(name: '没有分组'));

    expect(await names(const ListingQuery()), ['没有分组', '只进海淀', '两套都进']);
    expect(
      await names(
        ListingQuery(groups: ListingGroupFilter(groupIds: {haidian})),
      ),
      ['只进海淀', '两套都进'],
    );
    expect(
      await names(
        ListingQuery(groups: ListingGroupFilter(groupIds: {chaoyang})),
      ),
      ['两套都进'],
    );
    expect(
      await names(
        ListingQuery(groups: ListingGroupFilter(groupIds: {haidian, chaoyang})),
      ),
      ['只进海淀', '两套都进'],
    );
    expect(
      await names(
        ListingQuery(groups: const ListingGroupFilter(includeUngrouped: true)),
      ),
      ['没有分组'],
    );
    expect(
      await names(
        ListingQuery(
          groups: ListingGroupFilter(
            groupIds: {chaoyang},
            includeUngrouped: true,
          ),
        ),
      ),
      ['没有分组', '两套都进'],
    );
  });

  test('看房状态筛选：多选是并集，一个都不选时不过滤', () async {
    await repository.saveListing(
      ListingDraft(name: '待看', viewingStatus: ViewingStatus.toView),
    );
    await repository.saveListing(
      ListingDraft(name: '已看', viewingStatus: ViewingStatus.viewed),
    );
    await repository.saveListing(
      ListingDraft(name: '考虑中', viewingStatus: ViewingStatus.considering),
    );
    await repository.saveListing(
      ListingDraft(name: '已淘汰', viewingStatus: ViewingStatus.rejected),
    );
    await repository.saveListing(
      ListingDraft(name: '已签约', viewingStatus: ViewingStatus.signed),
    );

    expect(await names(const ListingQuery()), [
      '已签约',
      '已淘汰',
      '考虑中',
      '已看',
      '待看',
    ]);
    expect(
      await names(
        const ListingQuery(
          viewingStatuses: {ViewingStatus.viewed, ViewingStatus.considering},
        ),
      ),
      ['考虑中', '已看'],
    );
    expect(
      await names(const ListingQuery(viewingStatuses: {ViewingStatus.signed})),
      ['已签约'],
    );
  });

  test('月租区间是闭区间，没填月租的房源在筛选时排除', () async {
    await repository.saveListing(ListingDraft(name: '三千', monthlyRent: 3000));
    await repository.saveListing(ListingDraft(name: '五千', monthlyRent: 5000));
    await repository.saveListing(ListingDraft(name: '八千', monthlyRent: 8000));
    await repository.saveListing(ListingDraft(name: '没填月租'));

    expect(await names(const ListingQuery(minRent: 5000)), ['八千', '五千']);
    expect(await names(const ListingQuery(maxRent: 5000)), ['五千', '三千']);
    expect(await names(const ListingQuery(minRent: 3000, maxRent: 5000)), [
      '五千',
      '三千',
    ]);
    expect(await names(const ListingQuery(minRent: 6000)), ['八千']);
    expect(await names(const ListingQuery(maxRent: 2000)), isEmpty);
    expect(await names(const ListingQuery()), ['没填月租', '八千', '五千', '三千']);
  });

  test('搜索、分组、看房状态、月租区间和排序同时生效', () async {
    final haidian = await repository.createGroup('海淀');
    final chaoyang = await repository.createGroup('朝阳');

    Future<int> save({
      required String name,
      required String address,
      required ViewingStatus status,
      required double rent,
      required int rating,
      required List<int> groupIds,
    }) {
      return repository.saveListing(
        ListingDraft(
          name: name,
          address: address,
          longitude: 116.3,
          latitude: 39.9,
          viewingStatus: status,
          monthlyRent: rent,
          overallRating: rating,
          groupIds: groupIds,
        ),
      );
    }

    await save(
      name: '阳光里两居',
      address: '海淀区中关村大街 1 号',
      status: ViewingStatus.considering,
      rent: 5000,
      rating: 8,
      groupIds: [haidian],
    );
    await save(
      name: '阳光里一居',
      address: '海淀区学院路 2 号',
      status: ViewingStatus.viewed,
      rent: 4000,
      rating: 6,
      groupIds: [haidian],
    );
    await save(
      name: '朝阳里两居',
      address: '朝阳区建国路 3 号',
      status: ViewingStatus.considering,
      rent: 4500,
      rating: 9,
      groupIds: [chaoyang],
    );
    await save(
      name: '阳光里三居',
      address: '朝阳区望京街 4 号',
      status: ViewingStatus.considering,
      rent: 6000,
      rating: 7,
      groupIds: [chaoyang],
    );
    await save(
      name: '阳光里开间',
      address: '海淀区五道口 5 号',
      status: ViewingStatus.rejected,
      rent: 3500,
      rating: 5,
      groupIds: [haidian],
    );
    await save(
      name: '学院路两居',
      address: '海淀区学院路 6 号',
      status: ViewingStatus.considering,
      rent: 4500,
      rating: 10,
      groupIds: [haidian],
    );
    await save(
      name: '阳光里两居（房东直租）',
      address: '海淀区清河 7 号',
      status: ViewingStatus.considering,
      rent: 4500,
      rating: 9,
      groupIds: [haidian],
    );
    await save(
      name: '阳光里四居',
      address: '海淀区西二旗 8 号',
      status: ViewingStatus.considering,
      rent: 7000,
      rating: 6,
      groupIds: [haidian],
    );

    // 海淀 + 考虑中 + 月租 4000 到 5500 + 名称含「阳光里」，按综合评分从高到低。
    final query = ListingQuery(
      search: '阳光里',
      sort: ListingSort.overallRating,
      groups: ListingGroupFilter(groupIds: {haidian}),
      viewingStatuses: const {ViewingStatus.considering},
      minRent: 4000,
      maxRent: 5500,
    );
    expect(await names(query), ['阳光里两居（房东直租）', '阳光里两居']);

    // 同一批条件换成按月租从低到高。
    expect(
      await names(
        ListingQuery(
          search: query.search,
          sort: ListingSort.monthlyRent,
          descending: false,
          groups: query.groups,
          viewingStatuses: query.viewingStatuses,
          minRent: query.minRent,
          maxRent: query.maxRent,
        ),
      ),
      ['阳光里两居（房东直租）', '阳光里两居'],
    );

    // 搜索换成地址里的词，命中地址而不是名称。
    expect(
      await names(
        ListingQuery(
          search: '中关村',
          sort: query.sort,
          groups: query.groups,
          viewingStatuses: query.viewingStatuses,
          minRent: query.minRent,
          maxRent: query.maxRent,
        ),
      ),
      ['阳光里两居'],
    );

    // 放开月租上限，多出海淀的四居。
    expect(
      await names(
        ListingQuery(
          search: query.search,
          sort: query.sort,
          groups: query.groups,
          viewingStatuses: query.viewingStatuses,
          minRent: query.minRent,
        ),
      ),
      ['阳光里两居（房东直租）', '阳光里两居', '阳光里四居'],
    );

    // 搜索词放宽到「里」并去掉分组限制：朝阳那套也回来了；加回分组限制后它又消失。
    final withoutGroups = ListingQuery(
      search: '里',
      sort: query.sort,
      viewingStatuses: query.viewingStatuses,
      minRent: query.minRent,
      maxRent: query.maxRent,
    );
    expect(await names(withoutGroups), ['阳光里两居（房东直租）', '朝阳里两居', '阳光里两居']);
    expect(
      await names(
        ListingQuery(
          search: '里',
          sort: query.sort,
          groups: query.groups,
          viewingStatuses: query.viewingStatuses,
          minRent: query.minRent,
          maxRent: query.maxRent,
        ),
      ),
      ['阳光里两居（房东直租）', '阳光里两居'],
    );
  });
}
