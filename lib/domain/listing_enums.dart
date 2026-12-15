import 'package:roost/i18n/strings.g.dart';

/// 带中文标签的固定取值。
///
/// 存储规则：数据库和导出文件里一律存 [label] 返回的中文标签文本，
/// 标签取自 slang 的中文文案，界面展示与存储共用同一份文案。
abstract interface class LabeledEnum {
  String get label;
}

/// 在 [values] 里找出标签为 [label] 的取值；找不到就抛 [FormatException]。
T parseLabeledEnum<T extends LabeledEnum>(
  List<T> values,
  String label,
  String enumName,
) {
  for (final value in values) {
    if (value.label == label) {
      return value;
    }
  }
  throw FormatException('未知的$enumName标签：$label');
}

/// 出租类型。
enum RentalType implements LabeledEnum {
  whole,
  shared,
  studio;

  @override
  String get label => switch (this) {
    RentalType.whole => t.enums.rentalType.whole,
    RentalType.shared => t.enums.rentalType.shared,
    RentalType.studio => t.enums.rentalType.studio,
  };

  static RentalType fromLabel(String label) =>
      parseLabeledEnum(RentalType.values, label, '出租类型');
}

/// 房东类型。
enum LandlordType implements LabeledEnum {
  individual,
  sublessor,
  agency,
  apartmentBrand;

  @override
  String get label => switch (this) {
    LandlordType.individual => t.enums.landlordType.individual,
    LandlordType.sublessor => t.enums.landlordType.sublessor,
    LandlordType.agency => t.enums.landlordType.agency,
    LandlordType.apartmentBrand => t.enums.landlordType.apartmentBrand,
  };

  static LandlordType fromLabel(String label) =>
      parseLabeledEnum(LandlordType.values, label, '房东类型');
}

/// 看房状态。
enum ViewingStatus implements LabeledEnum {
  toView,
  viewed,
  considering,
  rejected,
  signed;

  @override
  String get label => switch (this) {
    ViewingStatus.toView => t.enums.viewingStatus.toView,
    ViewingStatus.viewed => t.enums.viewingStatus.viewed,
    ViewingStatus.considering => t.enums.viewingStatus.considering,
    ViewingStatus.rejected => t.enums.viewingStatus.rejected,
    ViewingStatus.signed => t.enums.viewingStatus.signed,
  };

  static ViewingStatus fromLabel(String label) =>
      parseLabeledEnum(ViewingStatus.values, label, '看房状态');
}

/// 主采光朝向。
enum Orientation implements LabeledEnum {
  east,
  south,
  west,
  north,
  southeast,
  northeast,
  southwest,
  northwest;

  @override
  String get label => switch (this) {
    Orientation.east => t.enums.orientation.east,
    Orientation.south => t.enums.orientation.south,
    Orientation.west => t.enums.orientation.west,
    Orientation.north => t.enums.orientation.north,
    Orientation.southeast => t.enums.orientation.southeast,
    Orientation.northeast => t.enums.orientation.northeast,
    Orientation.southwest => t.enums.orientation.southwest,
    Orientation.northwest => t.enums.orientation.northwest,
  };

  static Orientation fromLabel(String label) =>
      parseLabeledEnum(Orientation.values, label, '朝向');
}

/// 装修程度。
enum DecorationLevel implements LabeledEnum {
  bare,
  simple,
  refined;

  @override
  String get label => switch (this) {
    DecorationLevel.bare => t.enums.decorationLevel.bare,
    DecorationLevel.simple => t.enums.decorationLevel.simple,
    DecorationLevel.refined => t.enums.decorationLevel.refined,
  };

  static DecorationLevel fromLabel(String label) =>
      parseLabeledEnum(DecorationLevel.values, label, '装修程度');
}

/// 阳台。
enum Balcony implements LabeledEnum {
  none,
  enclosed,
  open;

  @override
  String get label => switch (this) {
    Balcony.none => t.enums.balcony.none,
    Balcony.enclosed => t.enums.balcony.enclosed,
    Balcony.open => t.enums.balcony.open,
  };

  static Balcony fromLabel(String label) =>
      parseLabeledEnum(Balcony.values, label, '阳台');
}

/// 厨房。
enum KitchenType implements LabeledEnum {
  independent,
  openPlan,
  shared,
  none;

  @override
  String get label => switch (this) {
    KitchenType.independent => t.enums.kitchenType.independent,
    KitchenType.openPlan => t.enums.kitchenType.openPlan,
    KitchenType.shared => t.enums.kitchenType.shared,
    KitchenType.none => t.enums.kitchenType.none,
  };

  static KitchenType fromLabel(String label) =>
      parseLabeledEnum(KitchenType.values, label, '厨房');
}

/// 卫生间类型。
enum BathroomType implements LabeledEnum {
  independent,
  shared,
  none;

  @override
  String get label => switch (this) {
    BathroomType.independent => t.enums.bathroomType.independent,
    BathroomType.shared => t.enums.bathroomType.shared,
    BathroomType.none => t.enums.bathroomType.none,
  };

  static BathroomType fromLabel(String label) =>
      parseLabeledEnum(BathroomType.values, label, '卫生间类型');
}

/// 水电计费方式。
enum BillingMethod implements LabeledEnum {
  residential,
  commercial,
  monthlyFlat,
  perPerson,
  other;

  @override
  String get label => switch (this) {
    BillingMethod.residential => t.enums.billingMethod.residential,
    BillingMethod.commercial => t.enums.billingMethod.commercial,
    BillingMethod.monthlyFlat => t.enums.billingMethod.monthlyFlat,
    BillingMethod.perPerson => t.enums.billingMethod.perPerson,
    BillingMethod.other => t.enums.billingMethod.other,
  };

  static BillingMethod fromLabel(String label) =>
      parseLabeledEnum(BillingMethod.values, label, '计费方式');
}

/// 额外固定费用的周期。
enum FeePeriod implements LabeledEnum {
  monthly,
  quarterly,
  yearly,
  oneTime;

  @override
  String get label => switch (this) {
    FeePeriod.monthly => t.enums.feePeriod.monthly,
    FeePeriod.quarterly => t.enums.feePeriod.quarterly,
    FeePeriod.yearly => t.enums.feePeriod.yearly,
    FeePeriod.oneTime => t.enums.feePeriod.oneTime,
  };

  static FeePeriod fromLabel(String label) =>
      parseLabeledEnum(FeePeriod.values, label, '费用周期');
}

/// 中介费的类型。
enum AgencyFeeType implements LabeledEnum {
  amount,
  ratio;

  @override
  String get label => switch (this) {
    AgencyFeeType.amount => t.enums.agencyFeeType.amount,
    AgencyFeeType.ratio => t.enums.agencyFeeType.ratio,
  };

  static AgencyFeeType fromLabel(String label) =>
      parseLabeledEnum(AgencyFeeType.values, label, '中介费类型');
}

/// 媒体类型。
enum MediaKind implements LabeledEnum {
  photo,
  video,
  floorPlan;

  @override
  String get label => switch (this) {
    MediaKind.photo => t.enums.mediaKind.photo,
    MediaKind.video => t.enums.mediaKind.video,
    MediaKind.floorPlan => t.enums.mediaKind.floorPlan,
  };

  static MediaKind fromLabel(String label) =>
      parseLabeledEnum(MediaKind.values, label, '媒体类型');
}

/// 照片的空间标签。
enum SpaceTag implements LabeledEnum {
  livingRoom,
  bedroom,
  kitchen,
  bathroom,
  balcony,
  exterior;

  @override
  String get label => switch (this) {
    SpaceTag.livingRoom => t.enums.spaceTag.livingRoom,
    SpaceTag.bedroom => t.enums.spaceTag.bedroom,
    SpaceTag.kitchen => t.enums.spaceTag.kitchen,
    SpaceTag.bathroom => t.enums.spaceTag.bathroom,
    SpaceTag.balcony => t.enums.spaceTag.balcony,
    SpaceTag.exterior => t.enums.spaceTag.exterior,
  };

  static SpaceTag fromLabel(String label) =>
      parseLabeledEnum(SpaceTag.values, label, '空间标签');
}
