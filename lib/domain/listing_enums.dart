import 'package:roost/i18n/strings.g.dart';

/// 带存储 key 和展示标签的固定取值。
///
/// 存储规则：数据库和导出文件里一律存 [key]。key 是与语言无关的自定义字符串，
/// 不随 slang 的翻译变化。[label] 只用于界面展示，取自 slang 的中文文案。
abstract interface class KeyedEnum {
  /// 存储和序列化用的 key。
  String get key;

  /// 界面展示用的中文标签。
  String get label;
}

/// 在 [values] 里找出 key 为 [key] 的取值；找不到就抛 [FormatException]。
T parseKeyedEnum<T extends KeyedEnum>(
  List<T> values,
  String key,
  String enumName,
) {
  for (final value in values) {
    if (value.key == key) {
      return value;
    }
  }
  throw FormatException('未知的$enumName key：$key');
}

/// 出租类型。
enum RentalType implements KeyedEnum {
  whole('whole'),
  shared('shared'),
  studio('studio');

  const RentalType(this.key);

  @override
  final String key;

  @override
  String get label => switch (this) {
    RentalType.whole => t.enums.rentalType.whole,
    RentalType.shared => t.enums.rentalType.shared,
    RentalType.studio => t.enums.rentalType.studio,
  };

  static RentalType fromKey(String key) =>
      parseKeyedEnum(RentalType.values, key, '出租类型');
}

/// 房东类型。
enum LandlordType implements KeyedEnum {
  individual('individual'),
  sublessor('sublessor'),
  agency('agency'),
  apartmentBrand('apartmentBrand');

  const LandlordType(this.key);

  @override
  final String key;

  @override
  String get label => switch (this) {
    LandlordType.individual => t.enums.landlordType.individual,
    LandlordType.sublessor => t.enums.landlordType.sublessor,
    LandlordType.agency => t.enums.landlordType.agency,
    LandlordType.apartmentBrand => t.enums.landlordType.apartmentBrand,
  };

  static LandlordType fromKey(String key) =>
      parseKeyedEnum(LandlordType.values, key, '房东类型');
}

/// 看房状态。
enum ViewingStatus implements KeyedEnum {
  toView('toView'),
  viewed('viewed'),
  considering('considering'),
  rejected('rejected'),
  signed('signed');

  const ViewingStatus(this.key);

  @override
  final String key;

  @override
  String get label => switch (this) {
    ViewingStatus.toView => t.enums.viewingStatus.toView,
    ViewingStatus.viewed => t.enums.viewingStatus.viewed,
    ViewingStatus.considering => t.enums.viewingStatus.considering,
    ViewingStatus.rejected => t.enums.viewingStatus.rejected,
    ViewingStatus.signed => t.enums.viewingStatus.signed,
  };

  static ViewingStatus fromKey(String key) =>
      parseKeyedEnum(ViewingStatus.values, key, '看房状态');
}

/// 主采光朝向。
enum Orientation implements KeyedEnum {
  east('east'),
  south('south'),
  west('west'),
  north('north'),
  southeast('southeast'),
  northeast('northeast'),
  southwest('southwest'),
  northwest('northwest');

  const Orientation(this.key);

  @override
  final String key;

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

  static Orientation fromKey(String key) =>
      parseKeyedEnum(Orientation.values, key, '朝向');
}

/// 装修程度。
enum DecorationLevel implements KeyedEnum {
  bare('bare'),
  simple('simple'),
  refined('refined');

  const DecorationLevel(this.key);

  @override
  final String key;

  @override
  String get label => switch (this) {
    DecorationLevel.bare => t.enums.decorationLevel.bare,
    DecorationLevel.simple => t.enums.decorationLevel.simple,
    DecorationLevel.refined => t.enums.decorationLevel.refined,
  };

  static DecorationLevel fromKey(String key) =>
      parseKeyedEnum(DecorationLevel.values, key, '装修程度');
}

/// 阳台。
enum Balcony implements KeyedEnum {
  none('none'),
  enclosed('enclosed'),
  open('open');

  const Balcony(this.key);

  @override
  final String key;

  @override
  String get label => switch (this) {
    Balcony.none => t.enums.balcony.none,
    Balcony.enclosed => t.enums.balcony.enclosed,
    Balcony.open => t.enums.balcony.open,
  };

  static Balcony fromKey(String key) =>
      parseKeyedEnum(Balcony.values, key, '阳台');
}

/// 厨房。
enum KitchenType implements KeyedEnum {
  independent('independent'),
  openPlan('openPlan'),
  shared('shared'),
  none('none');

  const KitchenType(this.key);

  @override
  final String key;

  @override
  String get label => switch (this) {
    KitchenType.independent => t.enums.kitchenType.independent,
    KitchenType.openPlan => t.enums.kitchenType.openPlan,
    KitchenType.shared => t.enums.kitchenType.shared,
    KitchenType.none => t.enums.kitchenType.none,
  };

  static KitchenType fromKey(String key) =>
      parseKeyedEnum(KitchenType.values, key, '厨房');
}

/// 卫生间类型。
enum BathroomType implements KeyedEnum {
  independent('independent'),
  shared('shared'),
  none('none');

  const BathroomType(this.key);

  @override
  final String key;

  @override
  String get label => switch (this) {
    BathroomType.independent => t.enums.bathroomType.independent,
    BathroomType.shared => t.enums.bathroomType.shared,
    BathroomType.none => t.enums.bathroomType.none,
  };

  static BathroomType fromKey(String key) =>
      parseKeyedEnum(BathroomType.values, key, '卫生间类型');
}

/// 水电计费方式。
enum BillingMethod implements KeyedEnum {
  residential('residential'),
  commercial('commercial'),
  monthlyFlat('monthlyFlat'),
  perPerson('perPerson'),
  other('other');

  const BillingMethod(this.key);

  @override
  final String key;

  @override
  String get label => switch (this) {
    BillingMethod.residential => t.enums.billingMethod.residential,
    BillingMethod.commercial => t.enums.billingMethod.commercial,
    BillingMethod.monthlyFlat => t.enums.billingMethod.monthlyFlat,
    BillingMethod.perPerson => t.enums.billingMethod.perPerson,
    BillingMethod.other => t.enums.billingMethod.other,
  };

  static BillingMethod fromKey(String key) =>
      parseKeyedEnum(BillingMethod.values, key, '计费方式');
}

/// 额外固定费用的周期。
enum FeePeriod implements KeyedEnum {
  monthly('monthly'),
  quarterly('quarterly'),
  yearly('yearly'),
  oneTime('oneTime');

  const FeePeriod(this.key);

  @override
  final String key;

  @override
  String get label => switch (this) {
    FeePeriod.monthly => t.enums.feePeriod.monthly,
    FeePeriod.quarterly => t.enums.feePeriod.quarterly,
    FeePeriod.yearly => t.enums.feePeriod.yearly,
    FeePeriod.oneTime => t.enums.feePeriod.oneTime,
  };

  static FeePeriod fromKey(String key) =>
      parseKeyedEnum(FeePeriod.values, key, '费用周期');
}

/// 中介费的类型。
enum AgencyFeeType implements KeyedEnum {
  amount('amount'),
  ratio('ratio');

  const AgencyFeeType(this.key);

  @override
  final String key;

  @override
  String get label => switch (this) {
    AgencyFeeType.amount => t.enums.agencyFeeType.amount,
    AgencyFeeType.ratio => t.enums.agencyFeeType.ratio,
  };

  static AgencyFeeType fromKey(String key) =>
      parseKeyedEnum(AgencyFeeType.values, key, '中介费类型');
}

/// 媒体类型。
enum MediaKind implements KeyedEnum {
  photo('photo'),
  video('video'),
  floorPlan('floorPlan');

  const MediaKind(this.key);

  @override
  final String key;

  @override
  String get label => switch (this) {
    MediaKind.photo => t.enums.mediaKind.photo,
    MediaKind.video => t.enums.mediaKind.video,
    MediaKind.floorPlan => t.enums.mediaKind.floorPlan,
  };

  static MediaKind fromKey(String key) =>
      parseKeyedEnum(MediaKind.values, key, '媒体类型');
}

/// 照片的空间标签。
enum SpaceTag implements KeyedEnum {
  livingRoom('livingRoom'),
  bedroom('bedroom'),
  kitchen('kitchen'),
  bathroom('bathroom'),
  balcony('balcony'),
  exterior('exterior');

  const SpaceTag(this.key);

  @override
  final String key;

  @override
  String get label => switch (this) {
    SpaceTag.livingRoom => t.enums.spaceTag.livingRoom,
    SpaceTag.bedroom => t.enums.spaceTag.bedroom,
    SpaceTag.kitchen => t.enums.spaceTag.kitchen,
    SpaceTag.bathroom => t.enums.spaceTag.bathroom,
    SpaceTag.balcony => t.enums.spaceTag.balcony,
    SpaceTag.exterior => t.enums.spaceTag.exterior,
  };

  static SpaceTag fromKey(String key) =>
      parseKeyedEnum(SpaceTag.values, key, '空间标签');
}
