import 'package:drift/drift.dart';
import 'package:path/path.dart' as p;
import 'package:roost/data/database/app_database.dart';
import 'package:roost/domain/listing_enums.dart';

/// 一份内存里的房源草稿：主表字段加各子清单。
///
/// 表单编辑的就是它；保存时由 [ListingRepository.saveListing] 在一个事务里写入。
class ListingDraft {
  ListingDraft({
    required this.name,
    this.id,
    this.address,
    this.longitude,
    this.latitude,
    this.nearestDoorDistanceMeters,
    this.fullAddressText,
    this.rentalType,
    this.landlordType,
    this.viewingStatus = ViewingStatus.toView,
    this.viewingDate,
    this.landlordName,
    this.landlordPhone,
    this.landlordWechat,
    this.landlordContactNote,
    this.buildingArea,
    this.layoutRooms,
    this.layoutHalls,
    this.layoutBathrooms,
    this.floor,
    this.totalFloors,
    this.hasElevator,
    this.orientation,
    this.decorationLevel,
    this.balcony,
    this.kitchenType,
    this.bathroomCount,
    this.bathroomType,
    this.bathroomWetDrySeparated,
    this.monthlyRent,
    this.depositMonths,
    this.paymentCycleMonths,
    this.waterBillingMethod,
    this.waterUnitPrice,
    this.waterMonthlyEstimate,
    this.electricityBillingMethod,
    this.electricityUnitPrice,
    this.electricityMonthlyEstimate,
    this.agencyFeeType,
    this.agencyFeeValue,
    this.minLeaseMonths,
    this.availableFrom,
    this.daylightDayLevel,
    this.daylightDayLux,
    this.daylightDayNote,
    this.daylightNightLevel,
    this.daylightNightLux,
    this.daylightNightNote,
    this.noiseDayLevel,
    this.noiseDayDb,
    this.noiseDayNote,
    this.noiseNightLevel,
    this.noiseNightDb,
    this.noiseNightNote,
    this.hygieneLevel,
    this.hygieneNote,
    this.waterPressureLevel,
    this.waterPressureNote,
    this.drainageLevel,
    this.drainageNote,
    this.landlordImpression,
    this.overallRating,
    List<ExtraFeeDraft>? extraFees,
    List<ListingSourceDraft>? sources,
    List<ApplianceDraft>? appliances,
    List<String>? pros,
    List<String>? cons,
    List<MediaDraft>? media,
    List<int>? groupIds,
  }) : extraFees = extraFees ?? [],
       sources = sources ?? [],
       appliances = appliances ?? [],
       pros = pros ?? [],
       cons = cons ?? [],
       media = media ?? [],
       groupIds = groupIds ?? [];

  /// 已有房源的 id；为空表示新建。
  final int? id;

  String name;

  // 基础概况与区位
  String? address;
  double? longitude;
  double? latitude;
  int? nearestDoorDistanceMeters;
  String? fullAddressText;
  RentalType? rentalType;
  LandlordType? landlordType;
  ViewingStatus viewingStatus;
  DateTime? viewingDate;
  String? landlordName;
  String? landlordPhone;
  String? landlordWechat;
  String? landlordContactNote;

  // 房屋物理参数
  double? buildingArea;
  int? layoutRooms;
  int? layoutHalls;
  int? layoutBathrooms;
  int? floor;
  int? totalFloors;
  bool? hasElevator;
  Orientation? orientation;
  DecorationLevel? decorationLevel;
  Balcony? balcony;
  KitchenType? kitchenType;
  int? bathroomCount;
  BathroomType? bathroomType;
  bool? bathroomWetDrySeparated;

  // 费用与租约条款
  double? monthlyRent;
  int? depositMonths;
  int? paymentCycleMonths;
  BillingMethod? waterBillingMethod;
  double? waterUnitPrice;
  double? waterMonthlyEstimate;
  BillingMethod? electricityBillingMethod;
  double? electricityUnitPrice;
  double? electricityMonthlyEstimate;
  AgencyFeeType? agencyFeeType;
  double? agencyFeeValue;
  int? minLeaseMonths;
  DateTime? availableFrom;

  // 室内配置与现场验房
  int? daylightDayLevel;
  double? daylightDayLux;
  String? daylightDayNote;
  int? daylightNightLevel;
  double? daylightNightLux;
  String? daylightNightNote;
  int? noiseDayLevel;
  double? noiseDayDb;
  String? noiseDayNote;
  int? noiseNightLevel;
  double? noiseNightDb;
  String? noiseNightNote;
  int? hygieneLevel;
  String? hygieneNote;
  int? waterPressureLevel;
  String? waterPressureNote;
  int? drainageLevel;
  String? drainageNote;

  // 多媒体与主观决策
  String? landlordImpression;
  int? overallRating;

  // 子清单
  List<ExtraFeeDraft> extraFees;
  List<ListingSourceDraft> sources;
  List<ApplianceDraft> appliances;
  List<String> pros;
  List<String> cons;
  List<MediaDraft> media;
  List<int> groupIds;
}

/// 额外固定费用的一条：名称、金额、周期。
class ExtraFeeDraft {
  ExtraFeeDraft({required this.name, this.amount, this.period});

  String name;
  double? amount;
  FeePeriod? period;
}

/// 房源来源的一条：平台、链接或备注。
class ListingSourceDraft {
  ListingSourceDraft({this.platform, this.linkOrNote});

  String? platform;
  String? linkOrNote;
}

/// 家电清单的一项：名称加数量。
class ApplianceDraft {
  ApplianceDraft({required this.name, this.quantity = 1});

  String name;
  int quantity;
}

/// 媒体的一条：照片、视频或户型草图。
class MediaDraft {
  MediaDraft({
    this.id,
    required this.kind,
    required this.relativePath,
    this.thumbnailRelativePath,
    this.isCover = false,
    this.spaceTags,
  });

  /// 已有媒体的 id；为空表示新增。
  final int? id;

  MediaKind kind;
  String relativePath;
  String? thumbnailRelativePath;
  bool isCover;
  List<SpaceTag>? spaceTags;
}

/// 一条房源连同它的全部子清单。
class ListingDetail {
  const ListingDetail({
    required this.listing,
    required this.extraFees,
    required this.sources,
    required this.appliances,
    required this.pros,
    required this.cons,
    required this.media,
    required this.groups,
  });

  final Listing listing;
  final List<ListingExtraFee> extraFees;
  final List<ListingSource> sources;
  final List<ListingAppliance> appliances;
  final List<ListingPro> pros;
  final List<ListingCon> cons;
  final List<MediaItem> media;
  final List<Group> groups;
}

/// 房源和分组的读写入口。
class ListingRepository {
  ListingRepository(this._db);

  final AppDatabase _db;

  /// 保存一份草稿：新建或整条覆盖已有房源，连同全部子清单，在一个事务里写入。
  ///
  /// 覆盖已有房源时，子清单先清空再按草稿重写；媒体带 id 的条目保留原来的 id。
  Future<int> saveListing(ListingDraft draft) async {
    final name = draft.name.trim();
    if (name.isEmpty) {
      throw ArgumentError.value(draft.name, 'name', '房源名称不能为空');
    }
    _checkLocation(draft);
    _checkRanges(draft);
    _checkMedia(draft.media);

    return _db.transaction(() async {
      final now = DateTime.now();
      final row = ListingsCompanion(
        name: Value(name),
        updatedAt: Value(now),
        address: Value(draft.address),
        longitude: Value(draft.longitude),
        latitude: Value(draft.latitude),
        nearestDoorDistanceMeters: Value(draft.nearestDoorDistanceMeters),
        fullAddressText: Value(draft.fullAddressText),
        rentalType: Value(draft.rentalType),
        landlordType: Value(draft.landlordType),
        viewingStatus: Value(draft.viewingStatus),
        viewingDate: Value(draft.viewingDate),
        landlordName: Value(draft.landlordName),
        landlordPhone: Value(draft.landlordPhone),
        landlordWechat: Value(draft.landlordWechat),
        landlordContactNote: Value(draft.landlordContactNote),
        buildingArea: Value(draft.buildingArea),
        layoutRooms: Value(draft.layoutRooms),
        layoutHalls: Value(draft.layoutHalls),
        layoutBathrooms: Value(draft.layoutBathrooms),
        floor: Value(draft.floor),
        totalFloors: Value(draft.totalFloors),
        hasElevator: Value(draft.hasElevator),
        orientation: Value(draft.orientation),
        decorationLevel: Value(draft.decorationLevel),
        balcony: Value(draft.balcony),
        kitchenType: Value(draft.kitchenType),
        bathroomCount: Value(draft.bathroomCount),
        bathroomType: Value(draft.bathroomType),
        bathroomWetDrySeparated: Value(draft.bathroomWetDrySeparated),
        monthlyRent: Value(draft.monthlyRent),
        depositMonths: Value(draft.depositMonths),
        paymentCycleMonths: Value(draft.paymentCycleMonths),
        waterBillingMethod: Value(draft.waterBillingMethod),
        waterUnitPrice: Value(draft.waterUnitPrice),
        waterMonthlyEstimate: Value(draft.waterMonthlyEstimate),
        electricityBillingMethod: Value(draft.electricityBillingMethod),
        electricityUnitPrice: Value(draft.electricityUnitPrice),
        electricityMonthlyEstimate: Value(draft.electricityMonthlyEstimate),
        agencyFeeType: Value(draft.agencyFeeType),
        agencyFeeValue: Value(draft.agencyFeeValue),
        minLeaseMonths: Value(draft.minLeaseMonths),
        availableFrom: Value(draft.availableFrom),
        daylightDayLevel: Value(draft.daylightDayLevel),
        daylightDayLux: Value(draft.daylightDayLux),
        daylightDayNote: Value(draft.daylightDayNote),
        daylightNightLevel: Value(draft.daylightNightLevel),
        daylightNightLux: Value(draft.daylightNightLux),
        daylightNightNote: Value(draft.daylightNightNote),
        noiseDayLevel: Value(draft.noiseDayLevel),
        noiseDayDb: Value(draft.noiseDayDb),
        noiseDayNote: Value(draft.noiseDayNote),
        noiseNightLevel: Value(draft.noiseNightLevel),
        noiseNightDb: Value(draft.noiseNightDb),
        noiseNightNote: Value(draft.noiseNightNote),
        hygieneLevel: Value(draft.hygieneLevel),
        hygieneNote: Value(draft.hygieneNote),
        waterPressureLevel: Value(draft.waterPressureLevel),
        waterPressureNote: Value(draft.waterPressureNote),
        drainageLevel: Value(draft.drainageLevel),
        drainageNote: Value(draft.drainageNote),
        landlordImpression: Value(draft.landlordImpression),
        overallRating: Value(draft.overallRating),
      );

      final int listingId;
      if (draft.id == null) {
        listingId = await _db
            .into(_db.listings)
            .insert(row.copyWith(createdAt: Value(now)));
      } else {
        listingId = draft.id!;
        final changed = await (_db.update(_db.listings)
              ..where((table) => table.id.equals(listingId)))
            .write(row);
        if (changed == 0) {
          throw StateError('要保存的房源不存在：$listingId');
        }
      }

      await _clearChildren(listingId);
      await _insertChildren(listingId, draft, now);
      return listingId;
    });
  }

  /// 读出一条房源连同它的全部子清单；不存在时返回 null。
  Future<ListingDetail?> getListing(int id) async {
    final listing = await (_db.select(_db.listings)
          ..where((table) => table.id.equals(id)))
        .getSingleOrNull();
    if (listing == null) {
      return null;
    }

    return ListingDetail(
      listing: listing,
      extraFees: await (_db.select(_db.listingExtraFees)
            ..where((table) => table.listingId.equals(id))
            ..orderBy([(table) => OrderingTerm.asc(table.position)]))
          .get(),
      sources: await (_db.select(_db.listingSources)
            ..where((table) => table.listingId.equals(id))
            ..orderBy([(table) => OrderingTerm.asc(table.position)]))
          .get(),
      appliances: await (_db.select(_db.listingAppliances)
            ..where((table) => table.listingId.equals(id))
            ..orderBy([(table) => OrderingTerm.asc(table.position)]))
          .get(),
      pros: await (_db.select(_db.listingPros)
            ..where((table) => table.listingId.equals(id))
            ..orderBy([(table) => OrderingTerm.asc(table.position)]))
          .get(),
      cons: await (_db.select(_db.listingCons)
            ..where((table) => table.listingId.equals(id))
            ..orderBy([(table) => OrderingTerm.asc(table.position)]))
          .get(),
      media: await _mediaOf(id),
      groups: await _groupsOf(id),
    );
  }

  /// 全部房源，最近更新的排在前面。
  Stream<List<Listing>> watchListings() {
    return (_db.select(_db.listings)..orderBy([
          (table) => OrderingTerm.desc(table.updatedAt),
          (table) => OrderingTerm.desc(table.id),
        ]))
        .watch();
  }

  /// 删除一条房源，连同它的子记录和分组关联。
  ///
  /// 返回被删掉的媒体文件相对路径（缩略图也在内），调用方据此清理沙盒里的文件。
  Future<List<String>> deleteListing(int id) {
    return _db.transaction(() async {
      final media = await _mediaOf(id);
      final paths = [
        for (final item in media) item.relativePath,
        for (final item in media)
          if (item.thumbnailRelativePath != null) item.thumbnailRelativePath!,
      ];

      await _clearChildren(id);
      await (_db.delete(_db.listings)..where((table) => table.id.equals(id)))
          .go();
      return paths;
    });
  }

  /// 新建一个分组；名称唯一，重名由数据库唯一约束拒绝。
  Future<int> createGroup(String name) {
    final trimmed = name.trim();
    if (trimmed.isEmpty) {
      throw ArgumentError.value(name, 'name', '分组名称不能为空');
    }
    return _db
        .into(_db.groups)
        .insert(GroupsCompanion(name: Value(trimmed), createdAt: Value(DateTime.now())));
  }

  /// 全部分组，按名称排序。
  Future<List<Group>> getGroups() {
    return (_db.select(_db.groups)..orderBy([(table) => OrderingTerm.asc(table.name)])).get();
  }

  /// 全部分组，按名称排序。
  Stream<List<Group>> watchGroups() {
    return (_db.select(_db.groups)..orderBy([(table) => OrderingTerm.asc(table.name)])).watch();
  }

  Future<List<MediaItem>> _mediaOf(int listingId) {
    return (_db.select(_db.mediaItems)
          ..where((table) => table.listingId.equals(listingId))
          ..orderBy([(table) => OrderingTerm.asc(table.position)]))
        .get();
  }

  Future<List<Group>> _groupsOf(int listingId) async {
    final rows = await (_db.select(_db.listingGroups).join([
      innerJoin(_db.groups, _db.groups.id.equalsExp(_db.listingGroups.groupId)),
    ])
          ..where(_db.listingGroups.listingId.equals(listingId))
          ..orderBy([OrderingTerm.asc(_db.groups.name)]))
        .get();
    return [for (final row in rows) row.readTable(_db.groups)];
  }

  Future<void> _clearChildren(int listingId) async {
    await (_db.delete(_db.listingExtraFees)
          ..where((table) => table.listingId.equals(listingId)))
        .go();
    await (_db.delete(_db.listingSources)
          ..where((table) => table.listingId.equals(listingId)))
        .go();
    await (_db.delete(_db.listingAppliances)
          ..where((table) => table.listingId.equals(listingId)))
        .go();
    await (_db.delete(_db.listingPros)
          ..where((table) => table.listingId.equals(listingId)))
        .go();
    await (_db.delete(_db.listingCons)
          ..where((table) => table.listingId.equals(listingId)))
        .go();
    await (_db.delete(_db.mediaItems)
          ..where((table) => table.listingId.equals(listingId)))
        .go();
    await (_db.delete(_db.listingGroups)
          ..where((table) => table.listingId.equals(listingId)))
        .go();
  }

  Future<void> _insertChildren(
    int listingId,
    ListingDraft draft,
    DateTime now,
  ) async {
    for (var i = 0; i < draft.extraFees.length; i++) {
      final fee = draft.extraFees[i];
      await _db
          .into(_db.listingExtraFees)
          .insert(
            ListingExtraFeesCompanion.insert(
              listingId: listingId,
              position: i,
              name: fee.name,
              amount: Value(fee.amount),
              period: Value(fee.period),
            ),
          );
    }

    for (var i = 0; i < draft.sources.length; i++) {
      final source = draft.sources[i];
      await _db
          .into(_db.listingSources)
          .insert(
            ListingSourcesCompanion.insert(
              listingId: listingId,
              position: i,
              platform: Value(source.platform),
              linkOrNote: Value(source.linkOrNote),
            ),
          );
    }

    for (var i = 0; i < draft.appliances.length; i++) {
      final appliance = draft.appliances[i];
      await _db
          .into(_db.listingAppliances)
          .insert(
            ListingAppliancesCompanion.insert(
              listingId: listingId,
              position: i,
              name: appliance.name,
              quantity: Value(appliance.quantity),
            ),
          );
    }

    for (var i = 0; i < draft.pros.length; i++) {
      await _db
          .into(_db.listingPros)
          .insert(
            ListingProsCompanion.insert(
              listingId: listingId,
              position: i,
              content: draft.pros[i],
            ),
          );
    }

    for (var i = 0; i < draft.cons.length; i++) {
      await _db
          .into(_db.listingCons)
          .insert(
            ListingConsCompanion.insert(
              listingId: listingId,
              position: i,
              content: draft.cons[i],
            ),
          );
    }

    for (var i = 0; i < draft.media.length; i++) {
      final item = draft.media[i];
      await _db
          .into(_db.mediaItems)
          .insert(
            MediaItemsCompanion.insert(
              id: item.id == null ? const Value.absent() : Value(item.id!),
              listingId: listingId,
              position: i,
              kind: item.kind,
              relativePath: item.relativePath,
              thumbnailRelativePath: Value(item.thumbnailRelativePath),
              isCover: Value(item.isCover),
              spaceTags: Value(item.spaceTags),
              createdAt: now,
            ),
          );
    }

    for (final groupId in draft.groupIds.toSet()) {
      await _db
          .into(_db.listingGroups)
          .insert(
            ListingGroupsCompanion.insert(
              listingId: listingId,
              groupId: groupId,
            ),
          );
    }
  }

  /// 地址只来自定位：没有经纬度就没有地址；经纬度必须成对出现。
  void _checkLocation(ListingDraft draft) {
    final hasAddress =
        draft.address != null && draft.address!.trim().isNotEmpty;
    final hasLongitude = draft.longitude != null;
    final hasLatitude = draft.latitude != null;

    if (hasLongitude != hasLatitude) {
      throw ArgumentError('经度和纬度必须同时有或同时没有');
    }
    if (hasAddress && !hasLongitude) {
      throw ArgumentError('地址只来自定位：没有经纬度时地址必须为空');
    }
  }

  /// 等级是 1 到 5，综合评分是 1 到 10。
  void _checkRanges(ListingDraft draft) {
    final levels = <String, int?>{
      '采光白天': draft.daylightDayLevel,
      '采光夜间': draft.daylightNightLevel,
      '噪音白天': draft.noiseDayLevel,
      '噪音夜间': draft.noiseNightLevel,
      '卫生状况': draft.hygieneLevel,
      '水压': draft.waterPressureLevel,
      '排水': draft.drainageLevel,
    };
    for (final entry in levels.entries) {
      final level = entry.value;
      if (level != null && (level < 1 || level > 5)) {
        throw ArgumentError('${entry.key}的等级必须是 1 到 5');
      }
    }

    final rating = draft.overallRating;
    if (rating != null && (rating < 1 || rating > 10)) {
      throw ArgumentError('综合评分必须是 1 到 10');
    }
  }

  /// 封面只能是照片，一条房源最多一张封面；媒体文件只存相对路径。
  void _checkMedia(List<MediaDraft> media) {
    final covers = media.where((item) => item.isCover).toList();
    if (covers.length > 1) {
      throw ArgumentError('一条房源最多一张封面');
    }
    for (final cover in covers) {
      if (cover.kind != MediaKind.photo) {
        throw ArgumentError('只有照片能当封面');
      }
    }

    for (final item in media) {
      _checkRelativePath(item.relativePath);
      final thumbnail = item.thumbnailRelativePath;
      if (thumbnail != null) {
        _checkRelativePath(thumbnail);
      }
    }
  }

  void _checkRelativePath(String path) {
    final isAbsolute =
        p.isAbsolute(path) ||
        p.posix.isAbsolute(path) ||
        p.windows.isAbsolute(path);
    if (path.trim().isEmpty || isAbsolute) {
      throw ArgumentError('媒体文件只存相对路径：$path');
    }
  }
}
