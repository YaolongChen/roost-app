import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:roost/domain/listing_enums.dart';

/// 固定取值一律以中文标签文本存进 TEXT 列，导出文件因此保持可读。
abstract class LabeledEnumConverter<T extends LabeledEnum>
    extends TypeConverter<T, String> {
  const LabeledEnumConverter();

  /// 这个取值类型的全部成员。
  List<T> get values;

  /// 读到未知标签时用来称呼这个取值类型。
  String get enumName;

  @override
  String toSql(T value) => value.label;

  @override
  T fromSql(String fromDb) => parseLabeledEnum(values, fromDb, enumName);
}

class RentalTypeConverter extends LabeledEnumConverter<RentalType> {
  const RentalTypeConverter();

  @override
  List<RentalType> get values => RentalType.values;

  @override
  String get enumName => '出租类型';
}

class LandlordTypeConverter extends LabeledEnumConverter<LandlordType> {
  const LandlordTypeConverter();

  @override
  List<LandlordType> get values => LandlordType.values;

  @override
  String get enumName => '房东类型';
}

class ViewingStatusConverter extends LabeledEnumConverter<ViewingStatus> {
  const ViewingStatusConverter();

  @override
  List<ViewingStatus> get values => ViewingStatus.values;

  @override
  String get enumName => '看房状态';
}

class OrientationConverter extends LabeledEnumConverter<Orientation> {
  const OrientationConverter();

  @override
  List<Orientation> get values => Orientation.values;

  @override
  String get enumName => '朝向';
}

class DecorationLevelConverter extends LabeledEnumConverter<DecorationLevel> {
  const DecorationLevelConverter();

  @override
  List<DecorationLevel> get values => DecorationLevel.values;

  @override
  String get enumName => '装修程度';
}

class BalconyConverter extends LabeledEnumConverter<Balcony> {
  const BalconyConverter();

  @override
  List<Balcony> get values => Balcony.values;

  @override
  String get enumName => '阳台';
}

class KitchenTypeConverter extends LabeledEnumConverter<KitchenType> {
  const KitchenTypeConverter();

  @override
  List<KitchenType> get values => KitchenType.values;

  @override
  String get enumName => '厨房';
}

class BathroomTypeConverter extends LabeledEnumConverter<BathroomType> {
  const BathroomTypeConverter();

  @override
  List<BathroomType> get values => BathroomType.values;

  @override
  String get enumName => '卫生间类型';
}

class BillingMethodConverter extends LabeledEnumConverter<BillingMethod> {
  const BillingMethodConverter();

  @override
  List<BillingMethod> get values => BillingMethod.values;

  @override
  String get enumName => '计费方式';
}

class FeePeriodConverter extends LabeledEnumConverter<FeePeriod> {
  const FeePeriodConverter();

  @override
  List<FeePeriod> get values => FeePeriod.values;

  @override
  String get enumName => '费用周期';
}

class AgencyFeeTypeConverter extends LabeledEnumConverter<AgencyFeeType> {
  const AgencyFeeTypeConverter();

  @override
  List<AgencyFeeType> get values => AgencyFeeType.values;

  @override
  String get enumName => '中介费类型';
}

class MediaKindConverter extends LabeledEnumConverter<MediaKind> {
  const MediaKindConverter();

  @override
  List<MediaKind> get values => MediaKind.values;

  @override
  String get enumName => '媒体类型';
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
