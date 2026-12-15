import 'package:drift/drift.dart';
import 'package:roost/data/database/converters.dart';
import 'package:roost/domain/listing_enums.dart';

/// 房源主表：除名称外的标量字段都可空。
class Listings extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  // 基础概况与区位
  TextColumn get address => text().nullable()();
  RealColumn get longitude => real().nullable()();
  RealColumn get latitude => real().nullable()();
  IntColumn get nearestDoorDistanceMeters => integer().nullable()();
  TextColumn get fullAddressText => text().nullable()();
  TextColumn get rentalType =>
      text().nullable().map(rentalTypeConverter)();
  TextColumn get landlordType =>
      text().nullable().map(landlordTypeConverter)();
  TextColumn get viewingStatus => text()
      .map(const ViewingStatusConverter())
      .clientDefault(() => ViewingStatus.toView.label)();
  DateTimeColumn get viewingDate => dateTime().nullable()();
  TextColumn get landlordName => text().nullable()();
  TextColumn get landlordPhone => text().nullable()();
  TextColumn get landlordWechat => text().nullable()();
  TextColumn get landlordContactNote => text().nullable()();

  // 房屋物理参数
  RealColumn get buildingArea => real().nullable()();
  IntColumn get layoutRooms => integer().nullable()();
  IntColumn get layoutHalls => integer().nullable()();
  IntColumn get layoutBathrooms => integer().nullable()();
  IntColumn get floor => integer().nullable()();
  IntColumn get totalFloors => integer().nullable()();
  BoolColumn get hasElevator => boolean().nullable()();
  TextColumn get orientation => text().nullable().map(orientationConverter)();
  TextColumn get decorationLevel =>
      text().nullable().map(decorationLevelConverter)();
  TextColumn get balcony => text().nullable().map(balconyConverter)();
  TextColumn get kitchenType => text().nullable().map(kitchenTypeConverter)();
  IntColumn get bathroomCount => integer().nullable()();
  TextColumn get bathroomType =>
      text().nullable().map(bathroomTypeConverter)();
  BoolColumn get bathroomWetDrySeparated => boolean().nullable()();

  // 费用与租约条款
  RealColumn get monthlyRent => real().nullable()();
  IntColumn get depositMonths => integer().nullable()();
  IntColumn get paymentCycleMonths => integer().nullable()();
  TextColumn get waterBillingMethod =>
      text().nullable().map(billingMethodConverter)();
  RealColumn get waterUnitPrice => real().nullable()();
  RealColumn get waterMonthlyEstimate => real().nullable()();
  TextColumn get electricityBillingMethod =>
      text().nullable().map(billingMethodConverter)();
  RealColumn get electricityUnitPrice => real().nullable()();
  RealColumn get electricityMonthlyEstimate => real().nullable()();
  TextColumn get agencyFeeType =>
      text().nullable().map(agencyFeeTypeConverter)();
  RealColumn get agencyFeeValue => real().nullable()();
  IntColumn get minLeaseMonths => integer().nullable()();
  DateTimeColumn get availableFrom => dateTime().nullable()();

  // 室内配置与现场验房
  IntColumn get daylightDayLevel => integer().nullable()();
  RealColumn get daylightDayLux => real().nullable()();
  TextColumn get daylightDayNote => text().nullable()();
  IntColumn get daylightNightLevel => integer().nullable()();
  RealColumn get daylightNightLux => real().nullable()();
  TextColumn get daylightNightNote => text().nullable()();
  IntColumn get noiseDayLevel => integer().nullable()();
  RealColumn get noiseDayDb => real().nullable()();
  TextColumn get noiseDayNote => text().nullable()();
  IntColumn get noiseNightLevel => integer().nullable()();
  RealColumn get noiseNightDb => real().nullable()();
  TextColumn get noiseNightNote => text().nullable()();
  IntColumn get hygieneLevel => integer().nullable()();
  TextColumn get hygieneNote => text().nullable()();
  IntColumn get waterPressureLevel => integer().nullable()();
  TextColumn get waterPressureNote => text().nullable()();
  IntColumn get drainageLevel => integer().nullable()();
  TextColumn get drainageNote => text().nullable()();

  // 多媒体与主观决策
  TextColumn get landlordImpression => text().nullable()();
  IntColumn get overallRating => integer().nullable()();
}

/// 额外固定费用清单：名称、金额、周期。
class ListingExtraFees extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get listingId =>
      integer().references(Listings, #id, onDelete: KeyAction.cascade)();
  IntColumn get position => integer()();
  TextColumn get name => text()();
  RealColumn get amount => real().nullable()();
  TextColumn get period => text().nullable().map(feePeriodConverter)();
}

/// 房源来源清单：平台加链接或备注。
class ListingSources extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get listingId =>
      integer().references(Listings, #id, onDelete: KeyAction.cascade)();
  IntColumn get position => integer()();
  TextColumn get platform => text().nullable()();
  TextColumn get linkOrNote => text().nullable()();
}

/// 家电清单：预设项或自定义项加数量。
class ListingAppliances extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get listingId =>
      integer().references(Listings, #id, onDelete: KeyAction.cascade)();
  IntColumn get position => integer()();
  TextColumn get name => text()();
  IntColumn get quantity => integer().clientDefault(() => 1)();
}

/// 优点清单：逐条短句。
class ListingPros extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get listingId =>
      integer().references(Listings, #id, onDelete: KeyAction.cascade)();
  IntColumn get position => integer()();
  TextColumn get content => text()();
}

/// 缺点清单：逐条短句。
class ListingCons extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get listingId =>
      integer().references(Listings, #id, onDelete: KeyAction.cascade)();
  IntColumn get position => integer()();
  TextColumn get content => text()();
}

/// 媒体：照片、视频、户型草图。文件复制进应用沙盒，这里只存相对路径。
class MediaItems extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get listingId =>
      integer().references(Listings, #id, onDelete: KeyAction.cascade)();
  IntColumn get position => integer()();
  TextColumn get kind => text().map(const MediaKindConverter())();
  TextColumn get relativePath => text()();
  TextColumn get thumbnailRelativePath => text().nullable()();
  BoolColumn get isCover => boolean().withDefault(const Constant(false))();
  TextColumn get spaceTags => text().nullable().map(spaceTagsConverter)();
  DateTimeColumn get createdAt => dateTime()();
}

/// 分组：扁平、不嵌套，名称唯一。
class Groups extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().unique()();
  DateTimeColumn get createdAt => dateTime()();
}

/// 房源与分组的多对多关联。
class ListingGroups extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get listingId =>
      integer().references(Listings, #id, onDelete: KeyAction.cascade)();
  IntColumn get groupId =>
      integer().references(Groups, #id, onDelete: KeyAction.cascade)();

  @override
  List<Set<Column<Object>>> get uniqueKeys => [
    {listingId, groupId},
  ];
}
