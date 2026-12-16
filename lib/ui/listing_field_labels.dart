import 'package:roost/domain/listing_fields.dart';
import 'package:roost/i18n/strings.g.dart';

/// 分区标题的中文文案。
String listingSectionLabel(ListingSection section) => switch (section) {
  ListingSection.overview => t.sections.overview,
  ListingSection.physical => t.sections.physical,
  ListingSection.costs => t.sections.costs,
  ListingSection.inspection => t.sections.inspection,
  ListingSection.media => t.sections.media,
};

/// 字段名称的中文文案，键与字段登记表一致。
String listingFieldLabel(String key) => switch (key) {
  'name' => t.fields.name,
  'rentalType' => t.fields.rentalType,
  'landlordType' => t.fields.landlordType,
  'viewingStatus' => t.fields.viewingStatus,
  'viewingDate' => t.fields.viewingDate,
  'landlordName' => t.fields.landlordName,
  'landlordPhone' => t.fields.landlordPhone,
  'landlordWechat' => t.fields.landlordWechat,
  'landlordContactNote' => t.fields.landlordContactNote,
  'sources' => t.fields.sources,
  'sourcePlatform' => t.fields.sourcePlatform,
  'sourceLinkOrNote' => t.fields.sourceLinkOrNote,
  'buildingArea' => t.fields.buildingArea,
  'layoutRooms' => t.fields.layoutRooms,
  'layoutHalls' => t.fields.layoutHalls,
  'layoutBathrooms' => t.fields.layoutBathrooms,
  'floor' => t.fields.floor,
  'totalFloors' => t.fields.totalFloors,
  'hasElevator' => t.fields.hasElevator,
  'orientation' => t.fields.orientation,
  'decorationLevel' => t.fields.decorationLevel,
  'balcony' => t.fields.balcony,
  'kitchenType' => t.fields.kitchenType,
  'bathroomCount' => t.fields.bathroomCount,
  'bathroomType' => t.fields.bathroomType,
  'bathroomWetDrySeparated' => t.fields.bathroomWetDrySeparated,
  'monthlyRent' => t.fields.monthlyRent,
  'depositMonths' => t.fields.depositMonths,
  'paymentCycleMonths' => t.fields.paymentCycleMonths,
  'waterBillingMethod' => t.fields.waterBillingMethod,
  'waterUnitPrice' => t.fields.waterUnitPrice,
  'waterMonthlyEstimate' => t.fields.waterMonthlyEstimate,
  'electricityBillingMethod' => t.fields.electricityBillingMethod,
  'electricityUnitPrice' => t.fields.electricityUnitPrice,
  'electricityMonthlyEstimate' => t.fields.electricityMonthlyEstimate,
  'extraFees' => t.fields.extraFees,
  'extraFeeName' => t.fields.extraFeeName,
  'extraFeeAmount' => t.fields.extraFeeAmount,
  'extraFeePeriod' => t.fields.extraFeePeriod,
  'agencyFeeType' => t.fields.agencyFeeType,
  'agencyFeeValue' => t.fields.agencyFeeValue,
  'minLeaseMonths' => t.fields.minLeaseMonths,
  'availableFrom' => t.fields.availableFrom,
  'overallRating' => t.fields.overallRating,
  _ => key,
};

/// 单位文案；没有单位或未知单位时返回 null。
String? listingUnitLabel(String? key) => switch (key) {
  null => null,
  'squareMeter' => t.units.squareMeter,
  'floor' => t.units.floor,
  'yuan' => t.units.yuan,
  'month' => t.units.month,
  _ => key,
};
