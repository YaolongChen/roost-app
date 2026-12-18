// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'backup_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BackupPayload _$BackupPayloadFromJson(Map<String, dynamic> json) =>
    _BackupPayload(
      formatVersion: (json['formatVersion'] as num).toInt(),
      exportedAt: DateTime.parse(json['exportedAt'] as String),
      listings: (json['listings'] as List<dynamic>)
          .map((e) => BackupListing.fromJson(e as Map<String, dynamic>))
          .toList(),
      extraFees: (json['extraFees'] as List<dynamic>)
          .map((e) => BackupExtraFee.fromJson(e as Map<String, dynamic>))
          .toList(),
      sources: (json['sources'] as List<dynamic>)
          .map((e) => BackupSource.fromJson(e as Map<String, dynamic>))
          .toList(),
      appliances: (json['appliances'] as List<dynamic>)
          .map((e) => BackupAppliance.fromJson(e as Map<String, dynamic>))
          .toList(),
      pros: (json['pros'] as List<dynamic>)
          .map((e) => BackupPro.fromJson(e as Map<String, dynamic>))
          .toList(),
      cons: (json['cons'] as List<dynamic>)
          .map((e) => BackupCon.fromJson(e as Map<String, dynamic>))
          .toList(),
      media: (json['media'] as List<dynamic>)
          .map((e) => BackupMedia.fromJson(e as Map<String, dynamic>))
          .toList(),
      groups: (json['groups'] as List<dynamic>)
          .map((e) => BackupGroup.fromJson(e as Map<String, dynamic>))
          .toList(),
      listingGroups: (json['listingGroups'] as List<dynamic>)
          .map((e) => BackupListingGroup.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$BackupPayloadToJson(_BackupPayload instance) =>
    <String, dynamic>{
      'formatVersion': instance.formatVersion,
      'exportedAt': instance.exportedAt.toIso8601String(),
      'listings': instance.listings,
      'extraFees': instance.extraFees,
      'sources': instance.sources,
      'appliances': instance.appliances,
      'pros': instance.pros,
      'cons': instance.cons,
      'media': instance.media,
      'groups': instance.groups,
      'listingGroups': instance.listingGroups,
    };

_BackupListing _$BackupListingFromJson(Map<String, dynamic> json) =>
    _BackupListing(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      address: json['address'] as String?,
      longitude: (json['longitude'] as num?)?.toDouble(),
      latitude: (json['latitude'] as num?)?.toDouble(),
      nearestDoorDistanceMeters: (json['nearestDoorDistanceMeters'] as num?)
          ?.toInt(),
      fullAddressText: json['fullAddressText'] as String?,
      rentalType: _rentalTypeFromJson(json['rentalType'] as String?),
      landlordType: _landlordTypeFromJson(json['landlordType'] as String?),
      viewingStatus: _viewingStatusFromJson(json['viewingStatus'] as String),
      viewingDate: json['viewingDate'] == null
          ? null
          : DateTime.parse(json['viewingDate'] as String),
      landlordName: json['landlordName'] as String?,
      landlordPhone: json['landlordPhone'] as String?,
      landlordWechat: json['landlordWechat'] as String?,
      landlordContactNote: json['landlordContactNote'] as String?,
      buildingArea: (json['buildingArea'] as num?)?.toDouble(),
      layoutRooms: (json['layoutRooms'] as num?)?.toInt(),
      layoutHalls: (json['layoutHalls'] as num?)?.toInt(),
      layoutBathrooms: (json['layoutBathrooms'] as num?)?.toInt(),
      floor: (json['floor'] as num?)?.toInt(),
      totalFloors: (json['totalFloors'] as num?)?.toInt(),
      hasElevator: json['hasElevator'] as bool?,
      orientation: _orientationFromJson(json['orientation'] as String?),
      decorationLevel: _decorationLevelFromJson(
        json['decorationLevel'] as String?,
      ),
      balcony: _balconyFromJson(json['balcony'] as String?),
      kitchenType: _kitchenTypeFromJson(json['kitchenType'] as String?),
      bathroomCount: (json['bathroomCount'] as num?)?.toInt(),
      bathroomType: _bathroomTypeFromJson(json['bathroomType'] as String?),
      bathroomWetDrySeparated: json['bathroomWetDrySeparated'] as bool?,
      monthlyRent: (json['monthlyRent'] as num?)?.toDouble(),
      depositMonths: (json['depositMonths'] as num?)?.toInt(),
      paymentCycleMonths: (json['paymentCycleMonths'] as num?)?.toInt(),
      waterBillingMethod: _billingMethodFromJson(
        json['waterBillingMethod'] as String?,
      ),
      waterUnitPrice: (json['waterUnitPrice'] as num?)?.toDouble(),
      waterMonthlyEstimate: (json['waterMonthlyEstimate'] as num?)?.toDouble(),
      electricityBillingMethod: _billingMethodFromJson(
        json['electricityBillingMethod'] as String?,
      ),
      electricityUnitPrice: (json['electricityUnitPrice'] as num?)?.toDouble(),
      electricityMonthlyEstimate: (json['electricityMonthlyEstimate'] as num?)
          ?.toDouble(),
      agencyFeeType: _agencyFeeTypeFromJson(json['agencyFeeType'] as String?),
      agencyFeeValue: (json['agencyFeeValue'] as num?)?.toDouble(),
      minLeaseMonths: (json['minLeaseMonths'] as num?)?.toInt(),
      availableFrom: json['availableFrom'] == null
          ? null
          : DateTime.parse(json['availableFrom'] as String),
      daylightDayLevel: (json['daylightDayLevel'] as num?)?.toInt(),
      daylightDayLux: (json['daylightDayLux'] as num?)?.toDouble(),
      daylightDayNote: json['daylightDayNote'] as String?,
      daylightNightLevel: (json['daylightNightLevel'] as num?)?.toInt(),
      daylightNightLux: (json['daylightNightLux'] as num?)?.toDouble(),
      daylightNightNote: json['daylightNightNote'] as String?,
      noiseDayLevel: (json['noiseDayLevel'] as num?)?.toInt(),
      noiseDayDb: (json['noiseDayDb'] as num?)?.toDouble(),
      noiseDayNote: json['noiseDayNote'] as String?,
      noiseNightLevel: (json['noiseNightLevel'] as num?)?.toInt(),
      noiseNightDb: (json['noiseNightDb'] as num?)?.toDouble(),
      noiseNightNote: json['noiseNightNote'] as String?,
      hygieneLevel: (json['hygieneLevel'] as num?)?.toInt(),
      hygieneNote: json['hygieneNote'] as String?,
      waterPressureLevel: (json['waterPressureLevel'] as num?)?.toInt(),
      waterPressureNote: json['waterPressureNote'] as String?,
      drainageLevel: (json['drainageLevel'] as num?)?.toInt(),
      drainageNote: json['drainageNote'] as String?,
      landlordImpression: json['landlordImpression'] as String?,
      overallRating: (json['overallRating'] as num?)?.toInt(),
    );

Map<String, dynamic> _$BackupListingToJson(_BackupListing instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'address': instance.address,
      'longitude': instance.longitude,
      'latitude': instance.latitude,
      'nearestDoorDistanceMeters': instance.nearestDoorDistanceMeters,
      'fullAddressText': instance.fullAddressText,
      'rentalType': _rentalTypeToJson(instance.rentalType),
      'landlordType': _landlordTypeToJson(instance.landlordType),
      'viewingStatus': _viewingStatusToJson(instance.viewingStatus),
      'viewingDate': instance.viewingDate?.toIso8601String(),
      'landlordName': instance.landlordName,
      'landlordPhone': instance.landlordPhone,
      'landlordWechat': instance.landlordWechat,
      'landlordContactNote': instance.landlordContactNote,
      'buildingArea': instance.buildingArea,
      'layoutRooms': instance.layoutRooms,
      'layoutHalls': instance.layoutHalls,
      'layoutBathrooms': instance.layoutBathrooms,
      'floor': instance.floor,
      'totalFloors': instance.totalFloors,
      'hasElevator': instance.hasElevator,
      'orientation': _orientationToJson(instance.orientation),
      'decorationLevel': _decorationLevelToJson(instance.decorationLevel),
      'balcony': _balconyToJson(instance.balcony),
      'kitchenType': _kitchenTypeToJson(instance.kitchenType),
      'bathroomCount': instance.bathroomCount,
      'bathroomType': _bathroomTypeToJson(instance.bathroomType),
      'bathroomWetDrySeparated': instance.bathroomWetDrySeparated,
      'monthlyRent': instance.monthlyRent,
      'depositMonths': instance.depositMonths,
      'paymentCycleMonths': instance.paymentCycleMonths,
      'waterBillingMethod': _billingMethodToJson(instance.waterBillingMethod),
      'waterUnitPrice': instance.waterUnitPrice,
      'waterMonthlyEstimate': instance.waterMonthlyEstimate,
      'electricityBillingMethod': _billingMethodToJson(
        instance.electricityBillingMethod,
      ),
      'electricityUnitPrice': instance.electricityUnitPrice,
      'electricityMonthlyEstimate': instance.electricityMonthlyEstimate,
      'agencyFeeType': _agencyFeeTypeToJson(instance.agencyFeeType),
      'agencyFeeValue': instance.agencyFeeValue,
      'minLeaseMonths': instance.minLeaseMonths,
      'availableFrom': instance.availableFrom?.toIso8601String(),
      'daylightDayLevel': instance.daylightDayLevel,
      'daylightDayLux': instance.daylightDayLux,
      'daylightDayNote': instance.daylightDayNote,
      'daylightNightLevel': instance.daylightNightLevel,
      'daylightNightLux': instance.daylightNightLux,
      'daylightNightNote': instance.daylightNightNote,
      'noiseDayLevel': instance.noiseDayLevel,
      'noiseDayDb': instance.noiseDayDb,
      'noiseDayNote': instance.noiseDayNote,
      'noiseNightLevel': instance.noiseNightLevel,
      'noiseNightDb': instance.noiseNightDb,
      'noiseNightNote': instance.noiseNightNote,
      'hygieneLevel': instance.hygieneLevel,
      'hygieneNote': instance.hygieneNote,
      'waterPressureLevel': instance.waterPressureLevel,
      'waterPressureNote': instance.waterPressureNote,
      'drainageLevel': instance.drainageLevel,
      'drainageNote': instance.drainageNote,
      'landlordImpression': instance.landlordImpression,
      'overallRating': instance.overallRating,
    };

_BackupExtraFee _$BackupExtraFeeFromJson(Map<String, dynamic> json) =>
    _BackupExtraFee(
      id: (json['id'] as num).toInt(),
      listingId: (json['listingId'] as num).toInt(),
      position: (json['position'] as num).toInt(),
      name: json['name'] as String,
      amount: (json['amount'] as num?)?.toDouble(),
      period: _feePeriodFromJson(json['period'] as String?),
    );

Map<String, dynamic> _$BackupExtraFeeToJson(_BackupExtraFee instance) =>
    <String, dynamic>{
      'id': instance.id,
      'listingId': instance.listingId,
      'position': instance.position,
      'name': instance.name,
      'amount': instance.amount,
      'period': _feePeriodToJson(instance.period),
    };

_BackupSource _$BackupSourceFromJson(Map<String, dynamic> json) =>
    _BackupSource(
      id: (json['id'] as num).toInt(),
      listingId: (json['listingId'] as num).toInt(),
      position: (json['position'] as num).toInt(),
      platform: json['platform'] as String?,
      linkOrNote: json['linkOrNote'] as String?,
    );

Map<String, dynamic> _$BackupSourceToJson(_BackupSource instance) =>
    <String, dynamic>{
      'id': instance.id,
      'listingId': instance.listingId,
      'position': instance.position,
      'platform': instance.platform,
      'linkOrNote': instance.linkOrNote,
    };

_BackupAppliance _$BackupApplianceFromJson(Map<String, dynamic> json) =>
    _BackupAppliance(
      id: (json['id'] as num).toInt(),
      listingId: (json['listingId'] as num).toInt(),
      position: (json['position'] as num).toInt(),
      name: json['name'] as String,
      quantity: (json['quantity'] as num).toInt(),
    );

Map<String, dynamic> _$BackupApplianceToJson(_BackupAppliance instance) =>
    <String, dynamic>{
      'id': instance.id,
      'listingId': instance.listingId,
      'position': instance.position,
      'name': instance.name,
      'quantity': instance.quantity,
    };

_BackupPro _$BackupProFromJson(Map<String, dynamic> json) => _BackupPro(
  id: (json['id'] as num).toInt(),
  listingId: (json['listingId'] as num).toInt(),
  position: (json['position'] as num).toInt(),
  content: json['content'] as String,
);

Map<String, dynamic> _$BackupProToJson(_BackupPro instance) =>
    <String, dynamic>{
      'id': instance.id,
      'listingId': instance.listingId,
      'position': instance.position,
      'content': instance.content,
    };

_BackupCon _$BackupConFromJson(Map<String, dynamic> json) => _BackupCon(
  id: (json['id'] as num).toInt(),
  listingId: (json['listingId'] as num).toInt(),
  position: (json['position'] as num).toInt(),
  content: json['content'] as String,
);

Map<String, dynamic> _$BackupConToJson(_BackupCon instance) =>
    <String, dynamic>{
      'id': instance.id,
      'listingId': instance.listingId,
      'position': instance.position,
      'content': instance.content,
    };

_BackupMedia _$BackupMediaFromJson(Map<String, dynamic> json) => _BackupMedia(
  id: (json['id'] as num).toInt(),
  listingId: (json['listingId'] as num).toInt(),
  position: (json['position'] as num).toInt(),
  kind: _mediaKindFromJson(json['kind'] as String),
  relativePath: json['relativePath'] as String,
  thumbnailRelativePath: json['thumbnailRelativePath'] as String?,
  isCover: json['isCover'] as bool,
  spaceTags: _spaceTagsFromJson(json['spaceTags'] as List?),
  createdAt: DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$BackupMediaToJson(_BackupMedia instance) =>
    <String, dynamic>{
      'id': instance.id,
      'listingId': instance.listingId,
      'position': instance.position,
      'kind': _mediaKindToJson(instance.kind),
      'relativePath': instance.relativePath,
      'thumbnailRelativePath': instance.thumbnailRelativePath,
      'isCover': instance.isCover,
      'spaceTags': _spaceTagsToJson(instance.spaceTags),
      'createdAt': instance.createdAt.toIso8601String(),
    };

_BackupGroup _$BackupGroupFromJson(Map<String, dynamic> json) => _BackupGroup(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$BackupGroupToJson(_BackupGroup instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'createdAt': instance.createdAt.toIso8601String(),
    };

_BackupListingGroup _$BackupListingGroupFromJson(Map<String, dynamic> json) =>
    _BackupListingGroup(
      id: (json['id'] as num).toInt(),
      listingId: (json['listingId'] as num).toInt(),
      groupId: (json['groupId'] as num).toInt(),
    );

Map<String, dynamic> _$BackupListingGroupToJson(_BackupListingGroup instance) =>
    <String, dynamic>{
      'id': instance.id,
      'listingId': instance.listingId,
      'groupId': instance.groupId,
    };
