import 'package:drift/drift.dart';
import 'package:roost/data/backup/backup_models.dart';
import 'package:roost/data/database/app_database.dart';

/// 房源主表行转导出模型。
extension ListingToBackup on Listing {
  BackupListing toBackup() => BackupListing(
    id: id,
    name: name,
    createdAt: createdAt,
    updatedAt: updatedAt,
    address: address,
    longitude: longitude,
    latitude: latitude,
    nearestDoorDistanceMeters: nearestDoorDistanceMeters,
    fullAddressText: fullAddressText,
    rentalType: rentalType,
    landlordType: landlordType,
    viewingStatus: viewingStatus,
    viewingDate: viewingDate,
    landlordName: landlordName,
    landlordPhone: landlordPhone,
    landlordWechat: landlordWechat,
    landlordContactNote: landlordContactNote,
    buildingArea: buildingArea,
    layoutRooms: layoutRooms,
    layoutHalls: layoutHalls,
    layoutBathrooms: layoutBathrooms,
    floor: floor,
    totalFloors: totalFloors,
    hasElevator: hasElevator,
    orientation: orientation,
    decorationLevel: decorationLevel,
    balcony: balcony,
    kitchenType: kitchenType,
    bathroomCount: bathroomCount,
    bathroomType: bathroomType,
    bathroomWetDrySeparated: bathroomWetDrySeparated,
    monthlyRent: monthlyRent,
    depositMonths: depositMonths,
    paymentCycleMonths: paymentCycleMonths,
    waterBillingMethod: waterBillingMethod,
    waterUnitPrice: waterUnitPrice,
    waterMonthlyEstimate: waterMonthlyEstimate,
    electricityBillingMethod: electricityBillingMethod,
    electricityUnitPrice: electricityUnitPrice,
    electricityMonthlyEstimate: electricityMonthlyEstimate,
    agencyFeeType: agencyFeeType,
    agencyFeeValue: agencyFeeValue,
    minLeaseMonths: minLeaseMonths,
    availableFrom: availableFrom,
    daylightDayLevel: daylightDayLevel,
    daylightDayLux: daylightDayLux,
    daylightDayNote: daylightDayNote,
    daylightNightLevel: daylightNightLevel,
    daylightNightLux: daylightNightLux,
    daylightNightNote: daylightNightNote,
    noiseDayLevel: noiseDayLevel,
    noiseDayDb: noiseDayDb,
    noiseDayNote: noiseDayNote,
    noiseNightLevel: noiseNightLevel,
    noiseNightDb: noiseNightDb,
    noiseNightNote: noiseNightNote,
    hygieneLevel: hygieneLevel,
    hygieneNote: hygieneNote,
    waterPressureLevel: waterPressureLevel,
    waterPressureNote: waterPressureNote,
    drainageLevel: drainageLevel,
    drainageNote: drainageNote,
    landlordImpression: landlordImpression,
    overallRating: overallRating,
  );
}

/// 导出模型转房源主表 Companion：所有列都显式写入（包括空值）。
extension BackupListingToDrift on BackupListing {
  ListingsCompanion toCompanion() => ListingsCompanion(
    id: Value(id),
    name: Value(name),
    createdAt: Value(createdAt),
    updatedAt: Value(updatedAt),
    address: Value(address),
    longitude: Value(longitude),
    latitude: Value(latitude),
    nearestDoorDistanceMeters: Value(nearestDoorDistanceMeters),
    fullAddressText: Value(fullAddressText),
    rentalType: Value(rentalType),
    landlordType: Value(landlordType),
    viewingStatus: Value(viewingStatus),
    viewingDate: Value(viewingDate),
    landlordName: Value(landlordName),
    landlordPhone: Value(landlordPhone),
    landlordWechat: Value(landlordWechat),
    landlordContactNote: Value(landlordContactNote),
    buildingArea: Value(buildingArea),
    layoutRooms: Value(layoutRooms),
    layoutHalls: Value(layoutHalls),
    layoutBathrooms: Value(layoutBathrooms),
    floor: Value(floor),
    totalFloors: Value(totalFloors),
    hasElevator: Value(hasElevator),
    orientation: Value(orientation),
    decorationLevel: Value(decorationLevel),
    balcony: Value(balcony),
    kitchenType: Value(kitchenType),
    bathroomCount: Value(bathroomCount),
    bathroomType: Value(bathroomType),
    bathroomWetDrySeparated: Value(bathroomWetDrySeparated),
    monthlyRent: Value(monthlyRent),
    depositMonths: Value(depositMonths),
    paymentCycleMonths: Value(paymentCycleMonths),
    waterBillingMethod: Value(waterBillingMethod),
    waterUnitPrice: Value(waterUnitPrice),
    waterMonthlyEstimate: Value(waterMonthlyEstimate),
    electricityBillingMethod: Value(electricityBillingMethod),
    electricityUnitPrice: Value(electricityUnitPrice),
    electricityMonthlyEstimate: Value(electricityMonthlyEstimate),
    agencyFeeType: Value(agencyFeeType),
    agencyFeeValue: Value(agencyFeeValue),
    minLeaseMonths: Value(minLeaseMonths),
    availableFrom: Value(availableFrom),
    daylightDayLevel: Value(daylightDayLevel),
    daylightDayLux: Value(daylightDayLux),
    daylightDayNote: Value(daylightDayNote),
    daylightNightLevel: Value(daylightNightLevel),
    daylightNightLux: Value(daylightNightLux),
    daylightNightNote: Value(daylightNightNote),
    noiseDayLevel: Value(noiseDayLevel),
    noiseDayDb: Value(noiseDayDb),
    noiseDayNote: Value(noiseDayNote),
    noiseNightLevel: Value(noiseNightLevel),
    noiseNightDb: Value(noiseNightDb),
    noiseNightNote: Value(noiseNightNote),
    hygieneLevel: Value(hygieneLevel),
    hygieneNote: Value(hygieneNote),
    waterPressureLevel: Value(waterPressureLevel),
    waterPressureNote: Value(waterPressureNote),
    drainageLevel: Value(drainageLevel),
    drainageNote: Value(drainageNote),
    landlordImpression: Value(landlordImpression),
    overallRating: Value(overallRating),
  );
}

extension ListingExtraFeeToBackup on ListingExtraFee {
  BackupExtraFee toBackup() => BackupExtraFee(
    id: id,
    listingId: listingId,
    position: position,
    name: name,
    amount: amount,
    period: period,
  );
}

extension BackupExtraFeeToDrift on BackupExtraFee {
  ListingExtraFeesCompanion toCompanion() => ListingExtraFeesCompanion(
    id: Value(id),
    listingId: Value(listingId),
    position: Value(position),
    name: Value(name),
    amount: Value(amount),
    period: Value(period),
  );
}

extension ListingSourceToBackup on ListingSource {
  BackupSource toBackup() => BackupSource(
    id: id,
    listingId: listingId,
    position: position,
    platform: platform,
    linkOrNote: linkOrNote,
  );
}

extension BackupSourceToDrift on BackupSource {
  ListingSourcesCompanion toCompanion() => ListingSourcesCompanion(
    id: Value(id),
    listingId: Value(listingId),
    position: Value(position),
    platform: Value(platform),
    linkOrNote: Value(linkOrNote),
  );
}

extension ListingApplianceToBackup on ListingAppliance {
  BackupAppliance toBackup() => BackupAppliance(
    id: id,
    listingId: listingId,
    position: position,
    name: name,
    quantity: quantity,
  );
}

extension BackupApplianceToDrift on BackupAppliance {
  ListingAppliancesCompanion toCompanion() => ListingAppliancesCompanion(
    id: Value(id),
    listingId: Value(listingId),
    position: Value(position),
    name: Value(name),
    quantity: Value(quantity),
  );
}

extension ListingProToBackup on ListingPro {
  BackupPro toBackup() => BackupPro(
    id: id,
    listingId: listingId,
    position: position,
    content: content,
  );
}

extension BackupProToDrift on BackupPro {
  ListingProsCompanion toCompanion() => ListingProsCompanion(
    id: Value(id),
    listingId: Value(listingId),
    position: Value(position),
    content: Value(content),
  );
}

extension ListingConToBackup on ListingCon {
  BackupCon toBackup() => BackupCon(
    id: id,
    listingId: listingId,
    position: position,
    content: content,
  );
}

extension BackupConToDrift on BackupCon {
  ListingConsCompanion toCompanion() => ListingConsCompanion(
    id: Value(id),
    listingId: Value(listingId),
    position: Value(position),
    content: Value(content),
  );
}

extension MediaItemToBackup on MediaItem {
  BackupMedia toBackup() => BackupMedia(
    id: id,
    listingId: listingId,
    position: position,
    kind: kind,
    relativePath: relativePath,
    thumbnailRelativePath: thumbnailRelativePath,
    isCover: isCover,
    spaceTags: spaceTags,
    createdAt: createdAt,
  );
}

extension BackupMediaToDrift on BackupMedia {
  MediaItemsCompanion toCompanion() => MediaItemsCompanion(
    id: Value(id),
    listingId: Value(listingId),
    position: Value(position),
    kind: Value(kind),
    relativePath: Value(relativePath),
    thumbnailRelativePath: Value(thumbnailRelativePath),
    isCover: Value(isCover),
    spaceTags: Value(spaceTags),
    createdAt: Value(createdAt),
  );
}

extension GroupToBackup on Group {
  BackupGroup toBackup() =>
      BackupGroup(id: id, name: name, createdAt: createdAt);
}

extension BackupGroupToDrift on BackupGroup {
  GroupsCompanion toCompanion() => GroupsCompanion(
    id: Value(id),
    name: Value(name),
    createdAt: Value(createdAt),
  );
}

extension ListingGroupToBackup on ListingGroup {
  BackupListingGroup toBackup() =>
      BackupListingGroup(id: id, listingId: listingId, groupId: groupId);
}

extension BackupListingGroupToDrift on BackupListingGroup {
  ListingGroupsCompanion toCompanion() => ListingGroupsCompanion(
    id: Value(id),
    listingId: Value(listingId),
    groupId: Value(groupId),
  );
}
