import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:roost/domain/listing_enums.dart';

/// 固定取值一律以中文标签文本存进 TEXT 列，导出文件因此保持可读。

class RentalTypeConverter extends TypeConverter<RentalType, String> {
  const RentalTypeConverter();

  @override
  String toSql(RentalType value) => value.label;

  @override
  RentalType fromSql(String fromDb) => RentalType.fromLabel(fromDb);
}

class LandlordTypeConverter extends TypeConverter<LandlordType, String> {
  const LandlordTypeConverter();

  @override
  String toSql(LandlordType value) => value.label;

  @override
  LandlordType fromSql(String fromDb) => LandlordType.fromLabel(fromDb);
}

class ViewingStatusConverter extends TypeConverter<ViewingStatus, String> {
  const ViewingStatusConverter();

  @override
  String toSql(ViewingStatus value) => value.label;

  @override
  ViewingStatus fromSql(String fromDb) => ViewingStatus.fromLabel(fromDb);
}

class OrientationConverter extends TypeConverter<Orientation, String> {
  const OrientationConverter();

  @override
  String toSql(Orientation value) => value.label;

  @override
  Orientation fromSql(String fromDb) => Orientation.fromLabel(fromDb);
}

class DecorationLevelConverter extends TypeConverter<DecorationLevel, String> {
  const DecorationLevelConverter();

  @override
  String toSql(DecorationLevel value) => value.label;

  @override
  DecorationLevel fromSql(String fromDb) => DecorationLevel.fromLabel(fromDb);
}

class BalconyConverter extends TypeConverter<Balcony, String> {
  const BalconyConverter();

  @override
  String toSql(Balcony value) => value.label;

  @override
  Balcony fromSql(String fromDb) => Balcony.fromLabel(fromDb);
}

class KitchenTypeConverter extends TypeConverter<KitchenType, String> {
  const KitchenTypeConverter();

  @override
  String toSql(KitchenType value) => value.label;

  @override
  KitchenType fromSql(String fromDb) => KitchenType.fromLabel(fromDb);
}

class BathroomTypeConverter extends TypeConverter<BathroomType, String> {
  const BathroomTypeConverter();

  @override
  String toSql(BathroomType value) => value.label;

  @override
  BathroomType fromSql(String fromDb) => BathroomType.fromLabel(fromDb);
}

class BillingMethodConverter extends TypeConverter<BillingMethod, String> {
  const BillingMethodConverter();

  @override
  String toSql(BillingMethod value) => value.label;

  @override
  BillingMethod fromSql(String fromDb) => BillingMethod.fromLabel(fromDb);
}

class FeePeriodConverter extends TypeConverter<FeePeriod, String> {
  const FeePeriodConverter();

  @override
  String toSql(FeePeriod value) => value.label;

  @override
  FeePeriod fromSql(String fromDb) => FeePeriod.fromLabel(fromDb);
}

class AgencyFeeTypeConverter extends TypeConverter<AgencyFeeType, String> {
  const AgencyFeeTypeConverter();

  @override
  String toSql(AgencyFeeType value) => value.label;

  @override
  AgencyFeeType fromSql(String fromDb) => AgencyFeeType.fromLabel(fromDb);
}

class MediaKindConverter extends TypeConverter<MediaKind, String> {
  const MediaKindConverter();

  @override
  String toSql(MediaKind value) => value.label;

  @override
  MediaKind fromSql(String fromDb) => MediaKind.fromLabel(fromDb);
}

/// 照片的空间标签可以多选，以 JSON 数组的形式存进一个 TEXT 列。
class SpaceTagsConverter extends TypeConverter<List<SpaceTag>, String> {
  const SpaceTagsConverter();

  @override
  String toSql(List<SpaceTag> value) =>
      jsonEncode([for (final tag in value) tag.label]);

  @override
  List<SpaceTag> fromSql(String fromDb) => [
    for (final label in jsonDecode(fromDb) as List)
      SpaceTag.fromLabel(label as String),
  ];
}

/// 可空列用的转换器：空值原样存成 NULL。
const rentalTypeConverter = NullAwareTypeConverter.wrap(
  RentalTypeConverter(),
);
const landlordTypeConverter = NullAwareTypeConverter.wrap(
  LandlordTypeConverter(),
);
const orientationConverter = NullAwareTypeConverter.wrap(
  OrientationConverter(),
);
const decorationLevelConverter = NullAwareTypeConverter.wrap(
  DecorationLevelConverter(),
);
const balconyConverter = NullAwareTypeConverter.wrap(BalconyConverter());
const kitchenTypeConverter = NullAwareTypeConverter.wrap(
  KitchenTypeConverter(),
);
const bathroomTypeConverter = NullAwareTypeConverter.wrap(
  BathroomTypeConverter(),
);
const billingMethodConverter = NullAwareTypeConverter.wrap(
  BillingMethodConverter(),
);
const feePeriodConverter = NullAwareTypeConverter.wrap(FeePeriodConverter());
const agencyFeeTypeConverter = NullAwareTypeConverter.wrap(
  AgencyFeeTypeConverter(),
);
const spaceTagsConverter = NullAwareTypeConverter.wrap(SpaceTagsConverter());
