import 'package:roost/domain/listing_enums.dart';
import 'package:roost/i18n/strings.g.dart';

/// 固定取值的界面标签，来自 slang 的中文文案。
///
/// 领域层只认 key；要在界面上显示中文时，用这里的 `label`。

extension RentalTypeLabel on RentalType {
  String get label => switch (this) {
    RentalType.whole => t.enums.rentalType.whole,
    RentalType.shared => t.enums.rentalType.shared,
    RentalType.studio => t.enums.rentalType.studio,
  };
}

extension LandlordTypeLabel on LandlordType {
  String get label => switch (this) {
    LandlordType.individual => t.enums.landlordType.individual,
    LandlordType.sublessor => t.enums.landlordType.sublessor,
    LandlordType.agency => t.enums.landlordType.agency,
    LandlordType.apartmentBrand => t.enums.landlordType.apartmentBrand,
  };
}

extension ViewingStatusLabel on ViewingStatus {
  String get label => switch (this) {
    ViewingStatus.toView => t.enums.viewingStatus.toView,
    ViewingStatus.viewed => t.enums.viewingStatus.viewed,
    ViewingStatus.considering => t.enums.viewingStatus.considering,
    ViewingStatus.rejected => t.enums.viewingStatus.rejected,
    ViewingStatus.signed => t.enums.viewingStatus.signed,
  };
}

extension OrientationLabel on Orientation {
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
}

extension DecorationLevelLabel on DecorationLevel {
  String get label => switch (this) {
    DecorationLevel.bare => t.enums.decorationLevel.bare,
    DecorationLevel.simple => t.enums.decorationLevel.simple,
    DecorationLevel.refined => t.enums.decorationLevel.refined,
  };
}

extension BalconyLabel on Balcony {
  String get label => switch (this) {
    Balcony.none => t.enums.balcony.none,
    Balcony.enclosed => t.enums.balcony.enclosed,
    Balcony.open => t.enums.balcony.open,
  };
}

extension KitchenTypeLabel on KitchenType {
  String get label => switch (this) {
    KitchenType.independent => t.enums.kitchenType.independent,
    KitchenType.openPlan => t.enums.kitchenType.openPlan,
    KitchenType.shared => t.enums.kitchenType.shared,
    KitchenType.none => t.enums.kitchenType.none,
  };
}

extension BathroomTypeLabel on BathroomType {
  String get label => switch (this) {
    BathroomType.independent => t.enums.bathroomType.independent,
    BathroomType.shared => t.enums.bathroomType.shared,
    BathroomType.none => t.enums.bathroomType.none,
  };
}

extension BillingMethodLabel on BillingMethod {
  String get label => switch (this) {
    BillingMethod.residential => t.enums.billingMethod.residential,
    BillingMethod.commercial => t.enums.billingMethod.commercial,
    BillingMethod.monthlyFlat => t.enums.billingMethod.monthlyFlat,
    BillingMethod.perPerson => t.enums.billingMethod.perPerson,
    BillingMethod.other => t.enums.billingMethod.other,
  };
}

extension FeePeriodLabel on FeePeriod {
  String get label => switch (this) {
    FeePeriod.monthly => t.enums.feePeriod.monthly,
    FeePeriod.quarterly => t.enums.feePeriod.quarterly,
    FeePeriod.yearly => t.enums.feePeriod.yearly,
    FeePeriod.oneTime => t.enums.feePeriod.oneTime,
  };
}

extension AgencyFeeTypeLabel on AgencyFeeType {
  String get label => switch (this) {
    AgencyFeeType.amount => t.enums.agencyFeeType.amount,
    AgencyFeeType.ratio => t.enums.agencyFeeType.ratio,
  };
}

extension MediaKindLabel on MediaKind {
  String get label => switch (this) {
    MediaKind.photo => t.enums.mediaKind.photo,
    MediaKind.video => t.enums.mediaKind.video,
    MediaKind.floorPlan => t.enums.mediaKind.floorPlan,
  };
}

extension SpaceTagLabel on SpaceTag {
  String get label => switch (this) {
    SpaceTag.livingRoom => t.enums.spaceTag.livingRoom,
    SpaceTag.bedroom => t.enums.spaceTag.bedroom,
    SpaceTag.kitchen => t.enums.spaceTag.kitchen,
    SpaceTag.bathroom => t.enums.spaceTag.bathroom,
    SpaceTag.balcony => t.enums.spaceTag.balcony,
    SpaceTag.exterior => t.enums.spaceTag.exterior,
  };
}

/// 按运行时的枚举类型取中文标签。
String keyedEnumLabel(KeyedEnum value) => switch (value) {
  RentalType rentalType => rentalType.label,
  LandlordType landlordType => landlordType.label,
  ViewingStatus viewingStatus => viewingStatus.label,
  Orientation orientation => orientation.label,
  DecorationLevel decorationLevel => decorationLevel.label,
  Balcony balcony => balcony.label,
  KitchenType kitchenType => kitchenType.label,
  BathroomType bathroomType => bathroomType.label,
  BillingMethod billingMethod => billingMethod.label,
  FeePeriod feePeriod => feePeriod.label,
  AgencyFeeType agencyFeeType => agencyFeeType.label,
  MediaKind mediaKind => mediaKind.label,
  SpaceTag spaceTag => spaceTag.label,
  _ => value.key,
};
