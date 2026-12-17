import 'package:roost/domain/listing_enums.dart';

/// 一份内存里的房源草稿：主表字段加各子清单。
///
/// 表单编辑的就是它；保存时由仓储在一个事务里写入。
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

/// 这一条房源来源至少填了平台或链接/备注中的一项。
bool isListingSourceFilled(ListingSourceDraft source) {
  return (source.platform?.trim().isNotEmpty ?? false) ||
      (source.linkOrNote?.trim().isNotEmpty ?? false);
}

/// 这一条固定费用至少填了名称、金额、周期中的一项。
bool isExtraFeeFilled(ExtraFeeDraft fee) {
  return fee.name.trim().isNotEmpty || fee.amount != null || fee.period != null;
}

/// 家电清单的一项：名称加数量。
class ApplianceDraft {
  ApplianceDraft({required this.name, this.quantity = 1});

  String name;
  int quantity;
}

/// 这一条家电填了名称。名称为空的空行保存时丢掉。
bool isApplianceFilled(ApplianceDraft appliance) {
  return appliance.name.trim().isNotEmpty;
}

/// 优点、缺点里的一条短句是否填了内容。空白行保存时丢掉。
bool isShortSentenceFilled(String text) {
  return text.trim().isNotEmpty;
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

  /// 这条媒体在沙盒里的全部文件相对路径：原文件加上缩略图（如果有）。
  List<String> get fileRelativePaths => [relativePath, ?thumbnailRelativePath];
}
