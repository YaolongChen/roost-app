/// 带存储 key 的固定取值。
///
/// 存储规则：数据库和导出文件里一律存 [key]。key 是与语言无关的自定义字符串。
/// 界面展示用的中文标签在 `lib/ui/listing_enum_labels.dart` 里，领域层不依赖文案。
abstract interface class KeyedEnum {
  /// 存储和序列化用的 key。
  String get key;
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

  static SpaceTag fromKey(String key) =>
      parseKeyedEnum(SpaceTag.values, key, '空间标签');
}
