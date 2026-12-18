import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:roost/domain/listing_enums.dart';

part 'backup_models.freezed.dart';
part 'backup_models.g.dart';

/// 当前备份格式版本。导入包里的 [BackupPayload.formatVersion] 必须与它一致。
const backupFormatVersion = 1;

RentalType? _rentalTypeFromJson(String? key) =>
    key == null ? null : RentalType.fromKey(key);
String? _rentalTypeToJson(RentalType? value) => value?.key;

LandlordType? _landlordTypeFromJson(String? key) =>
    key == null ? null : LandlordType.fromKey(key);
String? _landlordTypeToJson(LandlordType? value) => value?.key;

ViewingStatus _viewingStatusFromJson(String key) => ViewingStatus.fromKey(key);
String _viewingStatusToJson(ViewingStatus value) => value.key;

Orientation? _orientationFromJson(String? key) =>
    key == null ? null : Orientation.fromKey(key);
String? _orientationToJson(Orientation? value) => value?.key;

DecorationLevel? _decorationLevelFromJson(String? key) =>
    key == null ? null : DecorationLevel.fromKey(key);
String? _decorationLevelToJson(DecorationLevel? value) => value?.key;

Balcony? _balconyFromJson(String? key) =>
    key == null ? null : Balcony.fromKey(key);
String? _balconyToJson(Balcony? value) => value?.key;

KitchenType? _kitchenTypeFromJson(String? key) =>
    key == null ? null : KitchenType.fromKey(key);
String? _kitchenTypeToJson(KitchenType? value) => value?.key;

BathroomType? _bathroomTypeFromJson(String? key) =>
    key == null ? null : BathroomType.fromKey(key);
String? _bathroomTypeToJson(BathroomType? value) => value?.key;

BillingMethod? _billingMethodFromJson(String? key) =>
    key == null ? null : BillingMethod.fromKey(key);
String? _billingMethodToJson(BillingMethod? value) => value?.key;

AgencyFeeType? _agencyFeeTypeFromJson(String? key) =>
    key == null ? null : AgencyFeeType.fromKey(key);
String? _agencyFeeTypeToJson(AgencyFeeType? value) => value?.key;

FeePeriod? _feePeriodFromJson(String? key) =>
    key == null ? null : FeePeriod.fromKey(key);
String? _feePeriodToJson(FeePeriod? value) => value?.key;

MediaKind _mediaKindFromJson(String key) => MediaKind.fromKey(key);
String _mediaKindToJson(MediaKind value) => value.key;

List<SpaceTag>? _spaceTagsFromJson(List<dynamic>? keys) {
  if (keys == null) {
    return null;
  }
  return [for (final key in keys) SpaceTag.fromKey(key as String)];
}

List<String>? _spaceTagsToJson(List<SpaceTag>? tags) =>
    tags?.map((tag) => tag.key).toList();

/// 一份备份清单：版本号加上 9 张表的全部行。
@freezed
abstract class BackupPayload with _$BackupPayload {
  const factory BackupPayload({
    required int formatVersion,
    required DateTime exportedAt,
    required List<BackupListing> listings,
    required List<BackupExtraFee> extraFees,
    required List<BackupSource> sources,
    required List<BackupAppliance> appliances,
    required List<BackupPro> pros,
    required List<BackupCon> cons,
    required List<BackupMedia> media,
    required List<BackupGroup> groups,
    required List<BackupListingGroup> listingGroups,
  }) = _BackupPayload;

  factory BackupPayload.fromJson(Map<String, dynamic> json) =>
      _$BackupPayloadFromJson(json);
}

/// 备份清单的媒体路径集合：媒体行引用的原文件与缩略图。
extension BackupPayloadMediaPaths on BackupPayload {
  Set<String> get referencedMediaPaths => {
    for (final item in media) ...[
      item.relativePath,
      if (item.thumbnailRelativePath != null) item.thumbnailRelativePath!,
    ],
  };
}

/// 房源主表的一行：全部标量字段原样保留。
@freezed
abstract class BackupListing with _$BackupListing {
  const factory BackupListing({
    required int id,
    required String name,
    required DateTime createdAt,
    required DateTime updatedAt,
    String? address,
    double? longitude,
    double? latitude,
    int? nearestDoorDistanceMeters,
    String? fullAddressText,
    @JsonKey(fromJson: _rentalTypeFromJson, toJson: _rentalTypeToJson)
    RentalType? rentalType,
    @JsonKey(fromJson: _landlordTypeFromJson, toJson: _landlordTypeToJson)
    LandlordType? landlordType,
    @JsonKey(fromJson: _viewingStatusFromJson, toJson: _viewingStatusToJson)
    required ViewingStatus viewingStatus,
    DateTime? viewingDate,
    String? landlordName,
    String? landlordPhone,
    String? landlordWechat,
    String? landlordContactNote,
    double? buildingArea,
    int? layoutRooms,
    int? layoutHalls,
    int? layoutBathrooms,
    int? floor,
    int? totalFloors,
    bool? hasElevator,
    @JsonKey(fromJson: _orientationFromJson, toJson: _orientationToJson)
    Orientation? orientation,
    @JsonKey(fromJson: _decorationLevelFromJson, toJson: _decorationLevelToJson)
    DecorationLevel? decorationLevel,
    @JsonKey(fromJson: _balconyFromJson, toJson: _balconyToJson)
    Balcony? balcony,
    @JsonKey(fromJson: _kitchenTypeFromJson, toJson: _kitchenTypeToJson)
    KitchenType? kitchenType,
    int? bathroomCount,
    @JsonKey(fromJson: _bathroomTypeFromJson, toJson: _bathroomTypeToJson)
    BathroomType? bathroomType,
    bool? bathroomWetDrySeparated,
    double? monthlyRent,
    int? depositMonths,
    int? paymentCycleMonths,
    @JsonKey(fromJson: _billingMethodFromJson, toJson: _billingMethodToJson)
    BillingMethod? waterBillingMethod,
    double? waterUnitPrice,
    double? waterMonthlyEstimate,
    @JsonKey(fromJson: _billingMethodFromJson, toJson: _billingMethodToJson)
    BillingMethod? electricityBillingMethod,
    double? electricityUnitPrice,
    double? electricityMonthlyEstimate,
    @JsonKey(fromJson: _agencyFeeTypeFromJson, toJson: _agencyFeeTypeToJson)
    AgencyFeeType? agencyFeeType,
    double? agencyFeeValue,
    int? minLeaseMonths,
    DateTime? availableFrom,
    int? daylightDayLevel,
    double? daylightDayLux,
    String? daylightDayNote,
    int? daylightNightLevel,
    double? daylightNightLux,
    String? daylightNightNote,
    int? noiseDayLevel,
    double? noiseDayDb,
    String? noiseDayNote,
    int? noiseNightLevel,
    double? noiseNightDb,
    String? noiseNightNote,
    int? hygieneLevel,
    String? hygieneNote,
    int? waterPressureLevel,
    String? waterPressureNote,
    int? drainageLevel,
    String? drainageNote,
    String? landlordImpression,
    int? overallRating,
  }) = _BackupListing;

  factory BackupListing.fromJson(Map<String, dynamic> json) =>
      _$BackupListingFromJson(json);
}

/// 额外固定费用的一行。
@freezed
abstract class BackupExtraFee with _$BackupExtraFee {
  const factory BackupExtraFee({
    required int id,
    required int listingId,
    required int position,
    required String name,
    double? amount,
    @JsonKey(fromJson: _feePeriodFromJson, toJson: _feePeriodToJson)
    FeePeriod? period,
  }) = _BackupExtraFee;

  factory BackupExtraFee.fromJson(Map<String, dynamic> json) =>
      _$BackupExtraFeeFromJson(json);
}

/// 房源来源的一行。
@freezed
abstract class BackupSource with _$BackupSource {
  const factory BackupSource({
    required int id,
    required int listingId,
    required int position,
    String? platform,
    String? linkOrNote,
  }) = _BackupSource;

  factory BackupSource.fromJson(Map<String, dynamic> json) =>
      _$BackupSourceFromJson(json);
}

/// 家电清单的一行。名称是自由文本，按文本保存。
@freezed
abstract class BackupAppliance with _$BackupAppliance {
  const factory BackupAppliance({
    required int id,
    required int listingId,
    required int position,
    required String name,
    required int quantity,
  }) = _BackupAppliance;

  factory BackupAppliance.fromJson(Map<String, dynamic> json) =>
      _$BackupApplianceFromJson(json);
}

/// 优点的一行。
@freezed
abstract class BackupPro with _$BackupPro {
  const factory BackupPro({
    required int id,
    required int listingId,
    required int position,
    required String content,
  }) = _BackupPro;

  factory BackupPro.fromJson(Map<String, dynamic> json) =>
      _$BackupProFromJson(json);
}

/// 缺点的一行。
@freezed
abstract class BackupCon with _$BackupCon {
  const factory BackupCon({
    required int id,
    required int listingId,
    required int position,
    required String content,
  }) = _BackupCon;

  factory BackupCon.fromJson(Map<String, dynamic> json) =>
      _$BackupConFromJson(json);
}

/// 媒体的一行：只存相对路径与元数据，文件本身在 ZIP 里。
@freezed
abstract class BackupMedia with _$BackupMedia {
  const factory BackupMedia({
    required int id,
    required int listingId,
    required int position,
    @JsonKey(fromJson: _mediaKindFromJson, toJson: _mediaKindToJson)
    required MediaKind kind,
    required String relativePath,
    String? thumbnailRelativePath,
    required bool isCover,
    @JsonKey(fromJson: _spaceTagsFromJson, toJson: _spaceTagsToJson)
    List<SpaceTag>? spaceTags,
    required DateTime createdAt,
  }) = _BackupMedia;

  factory BackupMedia.fromJson(Map<String, dynamic> json) =>
      _$BackupMediaFromJson(json);
}

/// 分组的一行。
@freezed
abstract class BackupGroup with _$BackupGroup {
  const factory BackupGroup({
    required int id,
    required String name,
    required DateTime createdAt,
  }) = _BackupGroup;

  factory BackupGroup.fromJson(Map<String, dynamic> json) =>
      _$BackupGroupFromJson(json);
}

/// 房源与分组关联的一行。
@freezed
abstract class BackupListingGroup with _$BackupListingGroup {
  const factory BackupListingGroup({
    required int id,
    required int listingId,
    required int groupId,
  }) = _BackupListingGroup;

  factory BackupListingGroup.fromJson(Map<String, dynamic> json) =>
      _$BackupListingGroupFromJson(json);
}
