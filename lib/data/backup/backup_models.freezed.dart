// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'backup_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BackupPayload {

 int get formatVersion; DateTime get exportedAt; List<BackupListing> get listings; List<BackupExtraFee> get extraFees; List<BackupSource> get sources; List<BackupAppliance> get appliances; List<BackupPro> get pros; List<BackupCon> get cons; List<BackupMedia> get media; List<BackupGroup> get groups; List<BackupListingGroup> get listingGroups;
/// Create a copy of BackupPayload
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupPayloadCopyWith<BackupPayload> get copyWith => _$BackupPayloadCopyWithImpl<BackupPayload>(this as BackupPayload, _$identity);

  /// Serializes this BackupPayload to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BackupPayload;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupPayload&&(identical(other.formatVersion, _this.formatVersion) || other.formatVersion == _this.formatVersion)&&(identical(other.exportedAt, _this.exportedAt) || other.exportedAt == _this.exportedAt)&&const DeepCollectionEquality().equals(other.listings, _this.listings)&&const DeepCollectionEquality().equals(other.extraFees, _this.extraFees)&&const DeepCollectionEquality().equals(other.sources, _this.sources)&&const DeepCollectionEquality().equals(other.appliances, _this.appliances)&&const DeepCollectionEquality().equals(other.pros, _this.pros)&&const DeepCollectionEquality().equals(other.cons, _this.cons)&&const DeepCollectionEquality().equals(other.media, _this.media)&&const DeepCollectionEquality().equals(other.groups, _this.groups)&&const DeepCollectionEquality().equals(other.listingGroups, _this.listingGroups));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BackupPayload;
  return Object.hash(runtimeType,_this.formatVersion,_this.exportedAt,const DeepCollectionEquality().hash(_this.listings),const DeepCollectionEquality().hash(_this.extraFees),const DeepCollectionEquality().hash(_this.sources),const DeepCollectionEquality().hash(_this.appliances),const DeepCollectionEquality().hash(_this.pros),const DeepCollectionEquality().hash(_this.cons),const DeepCollectionEquality().hash(_this.media),const DeepCollectionEquality().hash(_this.groups),const DeepCollectionEquality().hash(_this.listingGroups));
}

@override
String toString() {
  final _this = this as BackupPayload;
  return 'BackupPayload(formatVersion: ${_this.formatVersion}, exportedAt: ${_this.exportedAt}, listings: ${_this.listings}, extraFees: ${_this.extraFees}, sources: ${_this.sources}, appliances: ${_this.appliances}, pros: ${_this.pros}, cons: ${_this.cons}, media: ${_this.media}, groups: ${_this.groups}, listingGroups: ${_this.listingGroups})';
}


}

/// @nodoc
abstract mixin class $BackupPayloadCopyWith<$Res>  {
  factory $BackupPayloadCopyWith(BackupPayload value, $Res Function(BackupPayload) _then) = _$BackupPayloadCopyWithImpl;
@useResult
$Res call({
 int formatVersion, DateTime exportedAt, List<BackupListing> listings, List<BackupExtraFee> extraFees, List<BackupSource> sources, List<BackupAppliance> appliances, List<BackupPro> pros, List<BackupCon> cons, List<BackupMedia> media, List<BackupGroup> groups, List<BackupListingGroup> listingGroups
});




}
/// @nodoc
class _$BackupPayloadCopyWithImpl<$Res>
    implements $BackupPayloadCopyWith<$Res> {
  _$BackupPayloadCopyWithImpl(this._self, this._then);

  final BackupPayload _self;
  final $Res Function(BackupPayload) _then;

/// Create a copy of BackupPayload
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? formatVersion = null,Object? exportedAt = null,Object? listings = null,Object? extraFees = null,Object? sources = null,Object? appliances = null,Object? pros = null,Object? cons = null,Object? media = null,Object? groups = null,Object? listingGroups = null,}) {
  return _then(BackupPayload(
formatVersion: null == formatVersion ? _self.formatVersion : formatVersion // ignore: cast_nullable_to_non_nullable
as int,exportedAt: null == exportedAt ? _self.exportedAt : exportedAt // ignore: cast_nullable_to_non_nullable
as DateTime,listings: null == listings ? _self.listings : listings // ignore: cast_nullable_to_non_nullable
as List<BackupListing>,extraFees: null == extraFees ? _self.extraFees : extraFees // ignore: cast_nullable_to_non_nullable
as List<BackupExtraFee>,sources: null == sources ? _self.sources : sources // ignore: cast_nullable_to_non_nullable
as List<BackupSource>,appliances: null == appliances ? _self.appliances : appliances // ignore: cast_nullable_to_non_nullable
as List<BackupAppliance>,pros: null == pros ? _self.pros : pros // ignore: cast_nullable_to_non_nullable
as List<BackupPro>,cons: null == cons ? _self.cons : cons // ignore: cast_nullable_to_non_nullable
as List<BackupCon>,media: null == media ? _self.media : media // ignore: cast_nullable_to_non_nullable
as List<BackupMedia>,groups: null == groups ? _self.groups : groups // ignore: cast_nullable_to_non_nullable
as List<BackupGroup>,listingGroups: null == listingGroups ? _self.listingGroups : listingGroups // ignore: cast_nullable_to_non_nullable
as List<BackupListingGroup>,
  ));
}

}


/// Adds pattern-matching-related methods to [BackupPayload].
extension BackupPayloadPatterns on BackupPayload {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BackupPayload value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BackupPayload() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BackupPayload value)  $default,){
final _that = this;
switch (_that) {
case _BackupPayload():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BackupPayload value)?  $default,){
final _that = this;
switch (_that) {
case _BackupPayload() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int formatVersion,  DateTime exportedAt,  List<BackupListing> listings,  List<BackupExtraFee> extraFees,  List<BackupSource> sources,  List<BackupAppliance> appliances,  List<BackupPro> pros,  List<BackupCon> cons,  List<BackupMedia> media,  List<BackupGroup> groups,  List<BackupListingGroup> listingGroups)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BackupPayload() when $default != null:
return $default(_that.formatVersion,_that.exportedAt,_that.listings,_that.extraFees,_that.sources,_that.appliances,_that.pros,_that.cons,_that.media,_that.groups,_that.listingGroups);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int formatVersion,  DateTime exportedAt,  List<BackupListing> listings,  List<BackupExtraFee> extraFees,  List<BackupSource> sources,  List<BackupAppliance> appliances,  List<BackupPro> pros,  List<BackupCon> cons,  List<BackupMedia> media,  List<BackupGroup> groups,  List<BackupListingGroup> listingGroups)  $default,) {final _that = this;
switch (_that) {
case _BackupPayload():
return $default(_that.formatVersion,_that.exportedAt,_that.listings,_that.extraFees,_that.sources,_that.appliances,_that.pros,_that.cons,_that.media,_that.groups,_that.listingGroups);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int formatVersion,  DateTime exportedAt,  List<BackupListing> listings,  List<BackupExtraFee> extraFees,  List<BackupSource> sources,  List<BackupAppliance> appliances,  List<BackupPro> pros,  List<BackupCon> cons,  List<BackupMedia> media,  List<BackupGroup> groups,  List<BackupListingGroup> listingGroups)?  $default,) {final _that = this;
switch (_that) {
case _BackupPayload() when $default != null:
return $default(_that.formatVersion,_that.exportedAt,_that.listings,_that.extraFees,_that.sources,_that.appliances,_that.pros,_that.cons,_that.media,_that.groups,_that.listingGroups);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BackupPayload implements BackupPayload {
  const _BackupPayload({required this.formatVersion, required this.exportedAt, required  List<BackupListing> listings, required  List<BackupExtraFee> extraFees, required  List<BackupSource> sources, required  List<BackupAppliance> appliances, required  List<BackupPro> pros, required  List<BackupCon> cons, required  List<BackupMedia> media, required  List<BackupGroup> groups, required  List<BackupListingGroup> listingGroups}): _listings = listings,_extraFees = extraFees,_sources = sources,_appliances = appliances,_pros = pros,_cons = cons,_media = media,_groups = groups,_listingGroups = listingGroups;
  factory _BackupPayload.fromJson(Map<String, dynamic> json) => _$BackupPayloadFromJson(json);

@override final  int formatVersion;
@override final  DateTime exportedAt;
 final  List<BackupListing> _listings;
@override List<BackupListing> get listings {
  if (_listings is EqualUnmodifiableListView) return _listings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_listings);
}

 final  List<BackupExtraFee> _extraFees;
@override List<BackupExtraFee> get extraFees {
  if (_extraFees is EqualUnmodifiableListView) return _extraFees;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_extraFees);
}

 final  List<BackupSource> _sources;
@override List<BackupSource> get sources {
  if (_sources is EqualUnmodifiableListView) return _sources;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sources);
}

 final  List<BackupAppliance> _appliances;
@override List<BackupAppliance> get appliances {
  if (_appliances is EqualUnmodifiableListView) return _appliances;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_appliances);
}

 final  List<BackupPro> _pros;
@override List<BackupPro> get pros {
  if (_pros is EqualUnmodifiableListView) return _pros;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pros);
}

 final  List<BackupCon> _cons;
@override List<BackupCon> get cons {
  if (_cons is EqualUnmodifiableListView) return _cons;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_cons);
}

 final  List<BackupMedia> _media;
@override List<BackupMedia> get media {
  if (_media is EqualUnmodifiableListView) return _media;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_media);
}

 final  List<BackupGroup> _groups;
@override List<BackupGroup> get groups {
  if (_groups is EqualUnmodifiableListView) return _groups;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_groups);
}

 final  List<BackupListingGroup> _listingGroups;
@override List<BackupListingGroup> get listingGroups {
  if (_listingGroups is EqualUnmodifiableListView) return _listingGroups;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_listingGroups);
}


/// Create a copy of BackupPayload
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BackupPayloadCopyWith<_BackupPayload> get copyWith => __$BackupPayloadCopyWithImpl<_BackupPayload>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BackupPayloadToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BackupPayload&&(identical(other.formatVersion, formatVersion) || other.formatVersion == formatVersion)&&(identical(other.exportedAt, exportedAt) || other.exportedAt == exportedAt)&&const DeepCollectionEquality().equals(other.listings, _listings)&&const DeepCollectionEquality().equals(other.extraFees, _extraFees)&&const DeepCollectionEquality().equals(other.sources, _sources)&&const DeepCollectionEquality().equals(other.appliances, _appliances)&&const DeepCollectionEquality().equals(other.pros, _pros)&&const DeepCollectionEquality().equals(other.cons, _cons)&&const DeepCollectionEquality().equals(other.media, _media)&&const DeepCollectionEquality().equals(other.groups, _groups)&&const DeepCollectionEquality().equals(other.listingGroups, _listingGroups));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,formatVersion,exportedAt,const DeepCollectionEquality().hash(_listings),const DeepCollectionEquality().hash(_extraFees),const DeepCollectionEquality().hash(_sources),const DeepCollectionEquality().hash(_appliances),const DeepCollectionEquality().hash(_pros),const DeepCollectionEquality().hash(_cons),const DeepCollectionEquality().hash(_media),const DeepCollectionEquality().hash(_groups),const DeepCollectionEquality().hash(_listingGroups));
}

@override
String toString() {
    return 'BackupPayload(formatVersion: $formatVersion, exportedAt: $exportedAt, listings: $listings, extraFees: $extraFees, sources: $sources, appliances: $appliances, pros: $pros, cons: $cons, media: $media, groups: $groups, listingGroups: $listingGroups)';
}


}

/// @nodoc
abstract mixin class _$BackupPayloadCopyWith<$Res> implements $BackupPayloadCopyWith<$Res> {
  factory _$BackupPayloadCopyWith(_BackupPayload value, $Res Function(_BackupPayload) _then) = __$BackupPayloadCopyWithImpl;
@override @useResult
$Res call({
 int formatVersion, DateTime exportedAt, List<BackupListing> listings, List<BackupExtraFee> extraFees, List<BackupSource> sources, List<BackupAppliance> appliances, List<BackupPro> pros, List<BackupCon> cons, List<BackupMedia> media, List<BackupGroup> groups, List<BackupListingGroup> listingGroups
});




}
/// @nodoc
class __$BackupPayloadCopyWithImpl<$Res>
    implements _$BackupPayloadCopyWith<$Res> {
  __$BackupPayloadCopyWithImpl(this._self, this._then);

  final _BackupPayload _self;
  final $Res Function(_BackupPayload) _then;

/// Create a copy of BackupPayload
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? formatVersion = null,Object? exportedAt = null,Object? listings = null,Object? extraFees = null,Object? sources = null,Object? appliances = null,Object? pros = null,Object? cons = null,Object? media = null,Object? groups = null,Object? listingGroups = null,}) {
  return _then(_BackupPayload(
formatVersion: null == formatVersion ? _self.formatVersion : formatVersion // ignore: cast_nullable_to_non_nullable
as int,exportedAt: null == exportedAt ? _self.exportedAt : exportedAt // ignore: cast_nullable_to_non_nullable
as DateTime,listings: null == listings ? _self._listings : listings // ignore: cast_nullable_to_non_nullable
as List<BackupListing>,extraFees: null == extraFees ? _self._extraFees : extraFees // ignore: cast_nullable_to_non_nullable
as List<BackupExtraFee>,sources: null == sources ? _self._sources : sources // ignore: cast_nullable_to_non_nullable
as List<BackupSource>,appliances: null == appliances ? _self._appliances : appliances // ignore: cast_nullable_to_non_nullable
as List<BackupAppliance>,pros: null == pros ? _self._pros : pros // ignore: cast_nullable_to_non_nullable
as List<BackupPro>,cons: null == cons ? _self._cons : cons // ignore: cast_nullable_to_non_nullable
as List<BackupCon>,media: null == media ? _self._media : media // ignore: cast_nullable_to_non_nullable
as List<BackupMedia>,groups: null == groups ? _self._groups : groups // ignore: cast_nullable_to_non_nullable
as List<BackupGroup>,listingGroups: null == listingGroups ? _self._listingGroups : listingGroups // ignore: cast_nullable_to_non_nullable
as List<BackupListingGroup>,
  ));
}


}


/// @nodoc
mixin _$BackupListing {

 int get id; String get name; DateTime get createdAt; DateTime get updatedAt; String? get address; double? get longitude; double? get latitude; int? get nearestDoorDistanceMeters; String? get fullAddressText;@JsonKey(fromJson: _rentalTypeFromJson, toJson: _rentalTypeToJson) RentalType? get rentalType;@JsonKey(fromJson: _landlordTypeFromJson, toJson: _landlordTypeToJson) LandlordType? get landlordType;@JsonKey(fromJson: _viewingStatusFromJson, toJson: _viewingStatusToJson) ViewingStatus get viewingStatus; DateTime? get viewingDate; String? get landlordName; String? get landlordPhone; String? get landlordWechat; String? get landlordContactNote; double? get buildingArea; int? get layoutRooms; int? get layoutHalls; int? get layoutBathrooms; int? get floor; int? get totalFloors; bool? get hasElevator;@JsonKey(fromJson: _orientationFromJson, toJson: _orientationToJson) Orientation? get orientation;@JsonKey(fromJson: _decorationLevelFromJson, toJson: _decorationLevelToJson) DecorationLevel? get decorationLevel;@JsonKey(fromJson: _balconyFromJson, toJson: _balconyToJson) Balcony? get balcony;@JsonKey(fromJson: _kitchenTypeFromJson, toJson: _kitchenTypeToJson) KitchenType? get kitchenType; int? get bathroomCount;@JsonKey(fromJson: _bathroomTypeFromJson, toJson: _bathroomTypeToJson) BathroomType? get bathroomType; bool? get bathroomWetDrySeparated; double? get monthlyRent; int? get depositMonths; int? get paymentCycleMonths;@JsonKey(fromJson: _billingMethodFromJson, toJson: _billingMethodToJson) BillingMethod? get waterBillingMethod; double? get waterUnitPrice; double? get waterMonthlyEstimate;@JsonKey(fromJson: _billingMethodFromJson, toJson: _billingMethodToJson) BillingMethod? get electricityBillingMethod; double? get electricityUnitPrice; double? get electricityMonthlyEstimate;@JsonKey(fromJson: _agencyFeeTypeFromJson, toJson: _agencyFeeTypeToJson) AgencyFeeType? get agencyFeeType; double? get agencyFeeValue; int? get minLeaseMonths; DateTime? get availableFrom; int? get daylightDayLevel; double? get daylightDayLux; String? get daylightDayNote; int? get daylightNightLevel; double? get daylightNightLux; String? get daylightNightNote; int? get noiseDayLevel; double? get noiseDayDb; String? get noiseDayNote; int? get noiseNightLevel; double? get noiseNightDb; String? get noiseNightNote; int? get hygieneLevel; String? get hygieneNote; int? get waterPressureLevel; String? get waterPressureNote; int? get drainageLevel; String? get drainageNote; String? get landlordImpression; int? get overallRating;
/// Create a copy of BackupListing
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupListingCopyWith<BackupListing> get copyWith => _$BackupListingCopyWithImpl<BackupListing>(this as BackupListing, _$identity);

  /// Serializes this BackupListing to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BackupListing;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupListing&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.address, _this.address) || other.address == _this.address)&&(identical(other.longitude, _this.longitude) || other.longitude == _this.longitude)&&(identical(other.latitude, _this.latitude) || other.latitude == _this.latitude)&&(identical(other.nearestDoorDistanceMeters, _this.nearestDoorDistanceMeters) || other.nearestDoorDistanceMeters == _this.nearestDoorDistanceMeters)&&(identical(other.fullAddressText, _this.fullAddressText) || other.fullAddressText == _this.fullAddressText)&&(identical(other.rentalType, _this.rentalType) || other.rentalType == _this.rentalType)&&(identical(other.landlordType, _this.landlordType) || other.landlordType == _this.landlordType)&&(identical(other.viewingStatus, _this.viewingStatus) || other.viewingStatus == _this.viewingStatus)&&(identical(other.viewingDate, _this.viewingDate) || other.viewingDate == _this.viewingDate)&&(identical(other.landlordName, _this.landlordName) || other.landlordName == _this.landlordName)&&(identical(other.landlordPhone, _this.landlordPhone) || other.landlordPhone == _this.landlordPhone)&&(identical(other.landlordWechat, _this.landlordWechat) || other.landlordWechat == _this.landlordWechat)&&(identical(other.landlordContactNote, _this.landlordContactNote) || other.landlordContactNote == _this.landlordContactNote)&&(identical(other.buildingArea, _this.buildingArea) || other.buildingArea == _this.buildingArea)&&(identical(other.layoutRooms, _this.layoutRooms) || other.layoutRooms == _this.layoutRooms)&&(identical(other.layoutHalls, _this.layoutHalls) || other.layoutHalls == _this.layoutHalls)&&(identical(other.layoutBathrooms, _this.layoutBathrooms) || other.layoutBathrooms == _this.layoutBathrooms)&&(identical(other.floor, _this.floor) || other.floor == _this.floor)&&(identical(other.totalFloors, _this.totalFloors) || other.totalFloors == _this.totalFloors)&&(identical(other.hasElevator, _this.hasElevator) || other.hasElevator == _this.hasElevator)&&(identical(other.orientation, _this.orientation) || other.orientation == _this.orientation)&&(identical(other.decorationLevel, _this.decorationLevel) || other.decorationLevel == _this.decorationLevel)&&(identical(other.balcony, _this.balcony) || other.balcony == _this.balcony)&&(identical(other.kitchenType, _this.kitchenType) || other.kitchenType == _this.kitchenType)&&(identical(other.bathroomCount, _this.bathroomCount) || other.bathroomCount == _this.bathroomCount)&&(identical(other.bathroomType, _this.bathroomType) || other.bathroomType == _this.bathroomType)&&(identical(other.bathroomWetDrySeparated, _this.bathroomWetDrySeparated) || other.bathroomWetDrySeparated == _this.bathroomWetDrySeparated)&&(identical(other.monthlyRent, _this.monthlyRent) || other.monthlyRent == _this.monthlyRent)&&(identical(other.depositMonths, _this.depositMonths) || other.depositMonths == _this.depositMonths)&&(identical(other.paymentCycleMonths, _this.paymentCycleMonths) || other.paymentCycleMonths == _this.paymentCycleMonths)&&(identical(other.waterBillingMethod, _this.waterBillingMethod) || other.waterBillingMethod == _this.waterBillingMethod)&&(identical(other.waterUnitPrice, _this.waterUnitPrice) || other.waterUnitPrice == _this.waterUnitPrice)&&(identical(other.waterMonthlyEstimate, _this.waterMonthlyEstimate) || other.waterMonthlyEstimate == _this.waterMonthlyEstimate)&&(identical(other.electricityBillingMethod, _this.electricityBillingMethod) || other.electricityBillingMethod == _this.electricityBillingMethod)&&(identical(other.electricityUnitPrice, _this.electricityUnitPrice) || other.electricityUnitPrice == _this.electricityUnitPrice)&&(identical(other.electricityMonthlyEstimate, _this.electricityMonthlyEstimate) || other.electricityMonthlyEstimate == _this.electricityMonthlyEstimate)&&(identical(other.agencyFeeType, _this.agencyFeeType) || other.agencyFeeType == _this.agencyFeeType)&&(identical(other.agencyFeeValue, _this.agencyFeeValue) || other.agencyFeeValue == _this.agencyFeeValue)&&(identical(other.minLeaseMonths, _this.minLeaseMonths) || other.minLeaseMonths == _this.minLeaseMonths)&&(identical(other.availableFrom, _this.availableFrom) || other.availableFrom == _this.availableFrom)&&(identical(other.daylightDayLevel, _this.daylightDayLevel) || other.daylightDayLevel == _this.daylightDayLevel)&&(identical(other.daylightDayLux, _this.daylightDayLux) || other.daylightDayLux == _this.daylightDayLux)&&(identical(other.daylightDayNote, _this.daylightDayNote) || other.daylightDayNote == _this.daylightDayNote)&&(identical(other.daylightNightLevel, _this.daylightNightLevel) || other.daylightNightLevel == _this.daylightNightLevel)&&(identical(other.daylightNightLux, _this.daylightNightLux) || other.daylightNightLux == _this.daylightNightLux)&&(identical(other.daylightNightNote, _this.daylightNightNote) || other.daylightNightNote == _this.daylightNightNote)&&(identical(other.noiseDayLevel, _this.noiseDayLevel) || other.noiseDayLevel == _this.noiseDayLevel)&&(identical(other.noiseDayDb, _this.noiseDayDb) || other.noiseDayDb == _this.noiseDayDb)&&(identical(other.noiseDayNote, _this.noiseDayNote) || other.noiseDayNote == _this.noiseDayNote)&&(identical(other.noiseNightLevel, _this.noiseNightLevel) || other.noiseNightLevel == _this.noiseNightLevel)&&(identical(other.noiseNightDb, _this.noiseNightDb) || other.noiseNightDb == _this.noiseNightDb)&&(identical(other.noiseNightNote, _this.noiseNightNote) || other.noiseNightNote == _this.noiseNightNote)&&(identical(other.hygieneLevel, _this.hygieneLevel) || other.hygieneLevel == _this.hygieneLevel)&&(identical(other.hygieneNote, _this.hygieneNote) || other.hygieneNote == _this.hygieneNote)&&(identical(other.waterPressureLevel, _this.waterPressureLevel) || other.waterPressureLevel == _this.waterPressureLevel)&&(identical(other.waterPressureNote, _this.waterPressureNote) || other.waterPressureNote == _this.waterPressureNote)&&(identical(other.drainageLevel, _this.drainageLevel) || other.drainageLevel == _this.drainageLevel)&&(identical(other.drainageNote, _this.drainageNote) || other.drainageNote == _this.drainageNote)&&(identical(other.landlordImpression, _this.landlordImpression) || other.landlordImpression == _this.landlordImpression)&&(identical(other.overallRating, _this.overallRating) || other.overallRating == _this.overallRating));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BackupListing;
  return Object.hashAll([runtimeType,_this.id,_this.name,_this.createdAt,_this.updatedAt,_this.address,_this.longitude,_this.latitude,_this.nearestDoorDistanceMeters,_this.fullAddressText,_this.rentalType,_this.landlordType,_this.viewingStatus,_this.viewingDate,_this.landlordName,_this.landlordPhone,_this.landlordWechat,_this.landlordContactNote,_this.buildingArea,_this.layoutRooms,_this.layoutHalls,_this.layoutBathrooms,_this.floor,_this.totalFloors,_this.hasElevator,_this.orientation,_this.decorationLevel,_this.balcony,_this.kitchenType,_this.bathroomCount,_this.bathroomType,_this.bathroomWetDrySeparated,_this.monthlyRent,_this.depositMonths,_this.paymentCycleMonths,_this.waterBillingMethod,_this.waterUnitPrice,_this.waterMonthlyEstimate,_this.electricityBillingMethod,_this.electricityUnitPrice,_this.electricityMonthlyEstimate,_this.agencyFeeType,_this.agencyFeeValue,_this.minLeaseMonths,_this.availableFrom,_this.daylightDayLevel,_this.daylightDayLux,_this.daylightDayNote,_this.daylightNightLevel,_this.daylightNightLux,_this.daylightNightNote,_this.noiseDayLevel,_this.noiseDayDb,_this.noiseDayNote,_this.noiseNightLevel,_this.noiseNightDb,_this.noiseNightNote,_this.hygieneLevel,_this.hygieneNote,_this.waterPressureLevel,_this.waterPressureNote,_this.drainageLevel,_this.drainageNote,_this.landlordImpression,_this.overallRating]);
}

@override
String toString() {
  final _this = this as BackupListing;
  return 'BackupListing(id: ${_this.id}, name: ${_this.name}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, address: ${_this.address}, longitude: ${_this.longitude}, latitude: ${_this.latitude}, nearestDoorDistanceMeters: ${_this.nearestDoorDistanceMeters}, fullAddressText: ${_this.fullAddressText}, rentalType: ${_this.rentalType}, landlordType: ${_this.landlordType}, viewingStatus: ${_this.viewingStatus}, viewingDate: ${_this.viewingDate}, landlordName: ${_this.landlordName}, landlordPhone: ${_this.landlordPhone}, landlordWechat: ${_this.landlordWechat}, landlordContactNote: ${_this.landlordContactNote}, buildingArea: ${_this.buildingArea}, layoutRooms: ${_this.layoutRooms}, layoutHalls: ${_this.layoutHalls}, layoutBathrooms: ${_this.layoutBathrooms}, floor: ${_this.floor}, totalFloors: ${_this.totalFloors}, hasElevator: ${_this.hasElevator}, orientation: ${_this.orientation}, decorationLevel: ${_this.decorationLevel}, balcony: ${_this.balcony}, kitchenType: ${_this.kitchenType}, bathroomCount: ${_this.bathroomCount}, bathroomType: ${_this.bathroomType}, bathroomWetDrySeparated: ${_this.bathroomWetDrySeparated}, monthlyRent: ${_this.monthlyRent}, depositMonths: ${_this.depositMonths}, paymentCycleMonths: ${_this.paymentCycleMonths}, waterBillingMethod: ${_this.waterBillingMethod}, waterUnitPrice: ${_this.waterUnitPrice}, waterMonthlyEstimate: ${_this.waterMonthlyEstimate}, electricityBillingMethod: ${_this.electricityBillingMethod}, electricityUnitPrice: ${_this.electricityUnitPrice}, electricityMonthlyEstimate: ${_this.electricityMonthlyEstimate}, agencyFeeType: ${_this.agencyFeeType}, agencyFeeValue: ${_this.agencyFeeValue}, minLeaseMonths: ${_this.minLeaseMonths}, availableFrom: ${_this.availableFrom}, daylightDayLevel: ${_this.daylightDayLevel}, daylightDayLux: ${_this.daylightDayLux}, daylightDayNote: ${_this.daylightDayNote}, daylightNightLevel: ${_this.daylightNightLevel}, daylightNightLux: ${_this.daylightNightLux}, daylightNightNote: ${_this.daylightNightNote}, noiseDayLevel: ${_this.noiseDayLevel}, noiseDayDb: ${_this.noiseDayDb}, noiseDayNote: ${_this.noiseDayNote}, noiseNightLevel: ${_this.noiseNightLevel}, noiseNightDb: ${_this.noiseNightDb}, noiseNightNote: ${_this.noiseNightNote}, hygieneLevel: ${_this.hygieneLevel}, hygieneNote: ${_this.hygieneNote}, waterPressureLevel: ${_this.waterPressureLevel}, waterPressureNote: ${_this.waterPressureNote}, drainageLevel: ${_this.drainageLevel}, drainageNote: ${_this.drainageNote}, landlordImpression: ${_this.landlordImpression}, overallRating: ${_this.overallRating})';
}


}

/// @nodoc
abstract mixin class $BackupListingCopyWith<$Res>  {
  factory $BackupListingCopyWith(BackupListing value, $Res Function(BackupListing) _then) = _$BackupListingCopyWithImpl;
@useResult
$Res call({
 int id, String name, DateTime createdAt, DateTime updatedAt, String? address, double? longitude, double? latitude, int? nearestDoorDistanceMeters, String? fullAddressText,@JsonKey(fromJson: _rentalTypeFromJson, toJson: _rentalTypeToJson) RentalType? rentalType,@JsonKey(fromJson: _landlordTypeFromJson, toJson: _landlordTypeToJson) LandlordType? landlordType,@JsonKey(fromJson: _viewingStatusFromJson, toJson: _viewingStatusToJson) ViewingStatus viewingStatus, DateTime? viewingDate, String? landlordName, String? landlordPhone, String? landlordWechat, String? landlordContactNote, double? buildingArea, int? layoutRooms, int? layoutHalls, int? layoutBathrooms, int? floor, int? totalFloors, bool? hasElevator,@JsonKey(fromJson: _orientationFromJson, toJson: _orientationToJson) Orientation? orientation,@JsonKey(fromJson: _decorationLevelFromJson, toJson: _decorationLevelToJson) DecorationLevel? decorationLevel,@JsonKey(fromJson: _balconyFromJson, toJson: _balconyToJson) Balcony? balcony,@JsonKey(fromJson: _kitchenTypeFromJson, toJson: _kitchenTypeToJson) KitchenType? kitchenType, int? bathroomCount,@JsonKey(fromJson: _bathroomTypeFromJson, toJson: _bathroomTypeToJson) BathroomType? bathroomType, bool? bathroomWetDrySeparated, double? monthlyRent, int? depositMonths, int? paymentCycleMonths,@JsonKey(fromJson: _billingMethodFromJson, toJson: _billingMethodToJson) BillingMethod? waterBillingMethod, double? waterUnitPrice, double? waterMonthlyEstimate,@JsonKey(fromJson: _billingMethodFromJson, toJson: _billingMethodToJson) BillingMethod? electricityBillingMethod, double? electricityUnitPrice, double? electricityMonthlyEstimate,@JsonKey(fromJson: _agencyFeeTypeFromJson, toJson: _agencyFeeTypeToJson) AgencyFeeType? agencyFeeType, double? agencyFeeValue, int? minLeaseMonths, DateTime? availableFrom, int? daylightDayLevel, double? daylightDayLux, String? daylightDayNote, int? daylightNightLevel, double? daylightNightLux, String? daylightNightNote, int? noiseDayLevel, double? noiseDayDb, String? noiseDayNote, int? noiseNightLevel, double? noiseNightDb, String? noiseNightNote, int? hygieneLevel, String? hygieneNote, int? waterPressureLevel, String? waterPressureNote, int? drainageLevel, String? drainageNote, String? landlordImpression, int? overallRating
});




}
/// @nodoc
class _$BackupListingCopyWithImpl<$Res>
    implements $BackupListingCopyWith<$Res> {
  _$BackupListingCopyWithImpl(this._self, this._then);

  final BackupListing _self;
  final $Res Function(BackupListing) _then;

/// Create a copy of BackupListing
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? createdAt = null,Object? updatedAt = null,Object? address = freezed,Object? longitude = freezed,Object? latitude = freezed,Object? nearestDoorDistanceMeters = freezed,Object? fullAddressText = freezed,Object? rentalType = freezed,Object? landlordType = freezed,Object? viewingStatus = null,Object? viewingDate = freezed,Object? landlordName = freezed,Object? landlordPhone = freezed,Object? landlordWechat = freezed,Object? landlordContactNote = freezed,Object? buildingArea = freezed,Object? layoutRooms = freezed,Object? layoutHalls = freezed,Object? layoutBathrooms = freezed,Object? floor = freezed,Object? totalFloors = freezed,Object? hasElevator = freezed,Object? orientation = freezed,Object? decorationLevel = freezed,Object? balcony = freezed,Object? kitchenType = freezed,Object? bathroomCount = freezed,Object? bathroomType = freezed,Object? bathroomWetDrySeparated = freezed,Object? monthlyRent = freezed,Object? depositMonths = freezed,Object? paymentCycleMonths = freezed,Object? waterBillingMethod = freezed,Object? waterUnitPrice = freezed,Object? waterMonthlyEstimate = freezed,Object? electricityBillingMethod = freezed,Object? electricityUnitPrice = freezed,Object? electricityMonthlyEstimate = freezed,Object? agencyFeeType = freezed,Object? agencyFeeValue = freezed,Object? minLeaseMonths = freezed,Object? availableFrom = freezed,Object? daylightDayLevel = freezed,Object? daylightDayLux = freezed,Object? daylightDayNote = freezed,Object? daylightNightLevel = freezed,Object? daylightNightLux = freezed,Object? daylightNightNote = freezed,Object? noiseDayLevel = freezed,Object? noiseDayDb = freezed,Object? noiseDayNote = freezed,Object? noiseNightLevel = freezed,Object? noiseNightDb = freezed,Object? noiseNightNote = freezed,Object? hygieneLevel = freezed,Object? hygieneNote = freezed,Object? waterPressureLevel = freezed,Object? waterPressureNote = freezed,Object? drainageLevel = freezed,Object? drainageNote = freezed,Object? landlordImpression = freezed,Object? overallRating = freezed,}) {
  return _then(BackupListing(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,longitude: freezed == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double?,latitude: freezed == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double?,nearestDoorDistanceMeters: freezed == nearestDoorDistanceMeters ? _self.nearestDoorDistanceMeters : nearestDoorDistanceMeters // ignore: cast_nullable_to_non_nullable
as int?,fullAddressText: freezed == fullAddressText ? _self.fullAddressText : fullAddressText // ignore: cast_nullable_to_non_nullable
as String?,rentalType: freezed == rentalType ? _self.rentalType : rentalType // ignore: cast_nullable_to_non_nullable
as RentalType?,landlordType: freezed == landlordType ? _self.landlordType : landlordType // ignore: cast_nullable_to_non_nullable
as LandlordType?,viewingStatus: null == viewingStatus ? _self.viewingStatus : viewingStatus // ignore: cast_nullable_to_non_nullable
as ViewingStatus,viewingDate: freezed == viewingDate ? _self.viewingDate : viewingDate // ignore: cast_nullable_to_non_nullable
as DateTime?,landlordName: freezed == landlordName ? _self.landlordName : landlordName // ignore: cast_nullable_to_non_nullable
as String?,landlordPhone: freezed == landlordPhone ? _self.landlordPhone : landlordPhone // ignore: cast_nullable_to_non_nullable
as String?,landlordWechat: freezed == landlordWechat ? _self.landlordWechat : landlordWechat // ignore: cast_nullable_to_non_nullable
as String?,landlordContactNote: freezed == landlordContactNote ? _self.landlordContactNote : landlordContactNote // ignore: cast_nullable_to_non_nullable
as String?,buildingArea: freezed == buildingArea ? _self.buildingArea : buildingArea // ignore: cast_nullable_to_non_nullable
as double?,layoutRooms: freezed == layoutRooms ? _self.layoutRooms : layoutRooms // ignore: cast_nullable_to_non_nullable
as int?,layoutHalls: freezed == layoutHalls ? _self.layoutHalls : layoutHalls // ignore: cast_nullable_to_non_nullable
as int?,layoutBathrooms: freezed == layoutBathrooms ? _self.layoutBathrooms : layoutBathrooms // ignore: cast_nullable_to_non_nullable
as int?,floor: freezed == floor ? _self.floor : floor // ignore: cast_nullable_to_non_nullable
as int?,totalFloors: freezed == totalFloors ? _self.totalFloors : totalFloors // ignore: cast_nullable_to_non_nullable
as int?,hasElevator: freezed == hasElevator ? _self.hasElevator : hasElevator // ignore: cast_nullable_to_non_nullable
as bool?,orientation: freezed == orientation ? _self.orientation : orientation // ignore: cast_nullable_to_non_nullable
as Orientation?,decorationLevel: freezed == decorationLevel ? _self.decorationLevel : decorationLevel // ignore: cast_nullable_to_non_nullable
as DecorationLevel?,balcony: freezed == balcony ? _self.balcony : balcony // ignore: cast_nullable_to_non_nullable
as Balcony?,kitchenType: freezed == kitchenType ? _self.kitchenType : kitchenType // ignore: cast_nullable_to_non_nullable
as KitchenType?,bathroomCount: freezed == bathroomCount ? _self.bathroomCount : bathroomCount // ignore: cast_nullable_to_non_nullable
as int?,bathroomType: freezed == bathroomType ? _self.bathroomType : bathroomType // ignore: cast_nullable_to_non_nullable
as BathroomType?,bathroomWetDrySeparated: freezed == bathroomWetDrySeparated ? _self.bathroomWetDrySeparated : bathroomWetDrySeparated // ignore: cast_nullable_to_non_nullable
as bool?,monthlyRent: freezed == monthlyRent ? _self.monthlyRent : monthlyRent // ignore: cast_nullable_to_non_nullable
as double?,depositMonths: freezed == depositMonths ? _self.depositMonths : depositMonths // ignore: cast_nullable_to_non_nullable
as int?,paymentCycleMonths: freezed == paymentCycleMonths ? _self.paymentCycleMonths : paymentCycleMonths // ignore: cast_nullable_to_non_nullable
as int?,waterBillingMethod: freezed == waterBillingMethod ? _self.waterBillingMethod : waterBillingMethod // ignore: cast_nullable_to_non_nullable
as BillingMethod?,waterUnitPrice: freezed == waterUnitPrice ? _self.waterUnitPrice : waterUnitPrice // ignore: cast_nullable_to_non_nullable
as double?,waterMonthlyEstimate: freezed == waterMonthlyEstimate ? _self.waterMonthlyEstimate : waterMonthlyEstimate // ignore: cast_nullable_to_non_nullable
as double?,electricityBillingMethod: freezed == electricityBillingMethod ? _self.electricityBillingMethod : electricityBillingMethod // ignore: cast_nullable_to_non_nullable
as BillingMethod?,electricityUnitPrice: freezed == electricityUnitPrice ? _self.electricityUnitPrice : electricityUnitPrice // ignore: cast_nullable_to_non_nullable
as double?,electricityMonthlyEstimate: freezed == electricityMonthlyEstimate ? _self.electricityMonthlyEstimate : electricityMonthlyEstimate // ignore: cast_nullable_to_non_nullable
as double?,agencyFeeType: freezed == agencyFeeType ? _self.agencyFeeType : agencyFeeType // ignore: cast_nullable_to_non_nullable
as AgencyFeeType?,agencyFeeValue: freezed == agencyFeeValue ? _self.agencyFeeValue : agencyFeeValue // ignore: cast_nullable_to_non_nullable
as double?,minLeaseMonths: freezed == minLeaseMonths ? _self.minLeaseMonths : minLeaseMonths // ignore: cast_nullable_to_non_nullable
as int?,availableFrom: freezed == availableFrom ? _self.availableFrom : availableFrom // ignore: cast_nullable_to_non_nullable
as DateTime?,daylightDayLevel: freezed == daylightDayLevel ? _self.daylightDayLevel : daylightDayLevel // ignore: cast_nullable_to_non_nullable
as int?,daylightDayLux: freezed == daylightDayLux ? _self.daylightDayLux : daylightDayLux // ignore: cast_nullable_to_non_nullable
as double?,daylightDayNote: freezed == daylightDayNote ? _self.daylightDayNote : daylightDayNote // ignore: cast_nullable_to_non_nullable
as String?,daylightNightLevel: freezed == daylightNightLevel ? _self.daylightNightLevel : daylightNightLevel // ignore: cast_nullable_to_non_nullable
as int?,daylightNightLux: freezed == daylightNightLux ? _self.daylightNightLux : daylightNightLux // ignore: cast_nullable_to_non_nullable
as double?,daylightNightNote: freezed == daylightNightNote ? _self.daylightNightNote : daylightNightNote // ignore: cast_nullable_to_non_nullable
as String?,noiseDayLevel: freezed == noiseDayLevel ? _self.noiseDayLevel : noiseDayLevel // ignore: cast_nullable_to_non_nullable
as int?,noiseDayDb: freezed == noiseDayDb ? _self.noiseDayDb : noiseDayDb // ignore: cast_nullable_to_non_nullable
as double?,noiseDayNote: freezed == noiseDayNote ? _self.noiseDayNote : noiseDayNote // ignore: cast_nullable_to_non_nullable
as String?,noiseNightLevel: freezed == noiseNightLevel ? _self.noiseNightLevel : noiseNightLevel // ignore: cast_nullable_to_non_nullable
as int?,noiseNightDb: freezed == noiseNightDb ? _self.noiseNightDb : noiseNightDb // ignore: cast_nullable_to_non_nullable
as double?,noiseNightNote: freezed == noiseNightNote ? _self.noiseNightNote : noiseNightNote // ignore: cast_nullable_to_non_nullable
as String?,hygieneLevel: freezed == hygieneLevel ? _self.hygieneLevel : hygieneLevel // ignore: cast_nullable_to_non_nullable
as int?,hygieneNote: freezed == hygieneNote ? _self.hygieneNote : hygieneNote // ignore: cast_nullable_to_non_nullable
as String?,waterPressureLevel: freezed == waterPressureLevel ? _self.waterPressureLevel : waterPressureLevel // ignore: cast_nullable_to_non_nullable
as int?,waterPressureNote: freezed == waterPressureNote ? _self.waterPressureNote : waterPressureNote // ignore: cast_nullable_to_non_nullable
as String?,drainageLevel: freezed == drainageLevel ? _self.drainageLevel : drainageLevel // ignore: cast_nullable_to_non_nullable
as int?,drainageNote: freezed == drainageNote ? _self.drainageNote : drainageNote // ignore: cast_nullable_to_non_nullable
as String?,landlordImpression: freezed == landlordImpression ? _self.landlordImpression : landlordImpression // ignore: cast_nullable_to_non_nullable
as String?,overallRating: freezed == overallRating ? _self.overallRating : overallRating // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [BackupListing].
extension BackupListingPatterns on BackupListing {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BackupListing value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BackupListing() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BackupListing value)  $default,){
final _that = this;
switch (_that) {
case _BackupListing():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BackupListing value)?  $default,){
final _that = this;
switch (_that) {
case _BackupListing() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  DateTime createdAt,  DateTime updatedAt,  String? address,  double? longitude,  double? latitude,  int? nearestDoorDistanceMeters,  String? fullAddressText, @JsonKey(fromJson: _rentalTypeFromJson, toJson: _rentalTypeToJson)  RentalType? rentalType, @JsonKey(fromJson: _landlordTypeFromJson, toJson: _landlordTypeToJson)  LandlordType? landlordType, @JsonKey(fromJson: _viewingStatusFromJson, toJson: _viewingStatusToJson)  ViewingStatus viewingStatus,  DateTime? viewingDate,  String? landlordName,  String? landlordPhone,  String? landlordWechat,  String? landlordContactNote,  double? buildingArea,  int? layoutRooms,  int? layoutHalls,  int? layoutBathrooms,  int? floor,  int? totalFloors,  bool? hasElevator, @JsonKey(fromJson: _orientationFromJson, toJson: _orientationToJson)  Orientation? orientation, @JsonKey(fromJson: _decorationLevelFromJson, toJson: _decorationLevelToJson)  DecorationLevel? decorationLevel, @JsonKey(fromJson: _balconyFromJson, toJson: _balconyToJson)  Balcony? balcony, @JsonKey(fromJson: _kitchenTypeFromJson, toJson: _kitchenTypeToJson)  KitchenType? kitchenType,  int? bathroomCount, @JsonKey(fromJson: _bathroomTypeFromJson, toJson: _bathroomTypeToJson)  BathroomType? bathroomType,  bool? bathroomWetDrySeparated,  double? monthlyRent,  int? depositMonths,  int? paymentCycleMonths, @JsonKey(fromJson: _billingMethodFromJson, toJson: _billingMethodToJson)  BillingMethod? waterBillingMethod,  double? waterUnitPrice,  double? waterMonthlyEstimate, @JsonKey(fromJson: _billingMethodFromJson, toJson: _billingMethodToJson)  BillingMethod? electricityBillingMethod,  double? electricityUnitPrice,  double? electricityMonthlyEstimate, @JsonKey(fromJson: _agencyFeeTypeFromJson, toJson: _agencyFeeTypeToJson)  AgencyFeeType? agencyFeeType,  double? agencyFeeValue,  int? minLeaseMonths,  DateTime? availableFrom,  int? daylightDayLevel,  double? daylightDayLux,  String? daylightDayNote,  int? daylightNightLevel,  double? daylightNightLux,  String? daylightNightNote,  int? noiseDayLevel,  double? noiseDayDb,  String? noiseDayNote,  int? noiseNightLevel,  double? noiseNightDb,  String? noiseNightNote,  int? hygieneLevel,  String? hygieneNote,  int? waterPressureLevel,  String? waterPressureNote,  int? drainageLevel,  String? drainageNote,  String? landlordImpression,  int? overallRating)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BackupListing() when $default != null:
return $default(_that.id,_that.name,_that.createdAt,_that.updatedAt,_that.address,_that.longitude,_that.latitude,_that.nearestDoorDistanceMeters,_that.fullAddressText,_that.rentalType,_that.landlordType,_that.viewingStatus,_that.viewingDate,_that.landlordName,_that.landlordPhone,_that.landlordWechat,_that.landlordContactNote,_that.buildingArea,_that.layoutRooms,_that.layoutHalls,_that.layoutBathrooms,_that.floor,_that.totalFloors,_that.hasElevator,_that.orientation,_that.decorationLevel,_that.balcony,_that.kitchenType,_that.bathroomCount,_that.bathroomType,_that.bathroomWetDrySeparated,_that.monthlyRent,_that.depositMonths,_that.paymentCycleMonths,_that.waterBillingMethod,_that.waterUnitPrice,_that.waterMonthlyEstimate,_that.electricityBillingMethod,_that.electricityUnitPrice,_that.electricityMonthlyEstimate,_that.agencyFeeType,_that.agencyFeeValue,_that.minLeaseMonths,_that.availableFrom,_that.daylightDayLevel,_that.daylightDayLux,_that.daylightDayNote,_that.daylightNightLevel,_that.daylightNightLux,_that.daylightNightNote,_that.noiseDayLevel,_that.noiseDayDb,_that.noiseDayNote,_that.noiseNightLevel,_that.noiseNightDb,_that.noiseNightNote,_that.hygieneLevel,_that.hygieneNote,_that.waterPressureLevel,_that.waterPressureNote,_that.drainageLevel,_that.drainageNote,_that.landlordImpression,_that.overallRating);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  DateTime createdAt,  DateTime updatedAt,  String? address,  double? longitude,  double? latitude,  int? nearestDoorDistanceMeters,  String? fullAddressText, @JsonKey(fromJson: _rentalTypeFromJson, toJson: _rentalTypeToJson)  RentalType? rentalType, @JsonKey(fromJson: _landlordTypeFromJson, toJson: _landlordTypeToJson)  LandlordType? landlordType, @JsonKey(fromJson: _viewingStatusFromJson, toJson: _viewingStatusToJson)  ViewingStatus viewingStatus,  DateTime? viewingDate,  String? landlordName,  String? landlordPhone,  String? landlordWechat,  String? landlordContactNote,  double? buildingArea,  int? layoutRooms,  int? layoutHalls,  int? layoutBathrooms,  int? floor,  int? totalFloors,  bool? hasElevator, @JsonKey(fromJson: _orientationFromJson, toJson: _orientationToJson)  Orientation? orientation, @JsonKey(fromJson: _decorationLevelFromJson, toJson: _decorationLevelToJson)  DecorationLevel? decorationLevel, @JsonKey(fromJson: _balconyFromJson, toJson: _balconyToJson)  Balcony? balcony, @JsonKey(fromJson: _kitchenTypeFromJson, toJson: _kitchenTypeToJson)  KitchenType? kitchenType,  int? bathroomCount, @JsonKey(fromJson: _bathroomTypeFromJson, toJson: _bathroomTypeToJson)  BathroomType? bathroomType,  bool? bathroomWetDrySeparated,  double? monthlyRent,  int? depositMonths,  int? paymentCycleMonths, @JsonKey(fromJson: _billingMethodFromJson, toJson: _billingMethodToJson)  BillingMethod? waterBillingMethod,  double? waterUnitPrice,  double? waterMonthlyEstimate, @JsonKey(fromJson: _billingMethodFromJson, toJson: _billingMethodToJson)  BillingMethod? electricityBillingMethod,  double? electricityUnitPrice,  double? electricityMonthlyEstimate, @JsonKey(fromJson: _agencyFeeTypeFromJson, toJson: _agencyFeeTypeToJson)  AgencyFeeType? agencyFeeType,  double? agencyFeeValue,  int? minLeaseMonths,  DateTime? availableFrom,  int? daylightDayLevel,  double? daylightDayLux,  String? daylightDayNote,  int? daylightNightLevel,  double? daylightNightLux,  String? daylightNightNote,  int? noiseDayLevel,  double? noiseDayDb,  String? noiseDayNote,  int? noiseNightLevel,  double? noiseNightDb,  String? noiseNightNote,  int? hygieneLevel,  String? hygieneNote,  int? waterPressureLevel,  String? waterPressureNote,  int? drainageLevel,  String? drainageNote,  String? landlordImpression,  int? overallRating)  $default,) {final _that = this;
switch (_that) {
case _BackupListing():
return $default(_that.id,_that.name,_that.createdAt,_that.updatedAt,_that.address,_that.longitude,_that.latitude,_that.nearestDoorDistanceMeters,_that.fullAddressText,_that.rentalType,_that.landlordType,_that.viewingStatus,_that.viewingDate,_that.landlordName,_that.landlordPhone,_that.landlordWechat,_that.landlordContactNote,_that.buildingArea,_that.layoutRooms,_that.layoutHalls,_that.layoutBathrooms,_that.floor,_that.totalFloors,_that.hasElevator,_that.orientation,_that.decorationLevel,_that.balcony,_that.kitchenType,_that.bathroomCount,_that.bathroomType,_that.bathroomWetDrySeparated,_that.monthlyRent,_that.depositMonths,_that.paymentCycleMonths,_that.waterBillingMethod,_that.waterUnitPrice,_that.waterMonthlyEstimate,_that.electricityBillingMethod,_that.electricityUnitPrice,_that.electricityMonthlyEstimate,_that.agencyFeeType,_that.agencyFeeValue,_that.minLeaseMonths,_that.availableFrom,_that.daylightDayLevel,_that.daylightDayLux,_that.daylightDayNote,_that.daylightNightLevel,_that.daylightNightLux,_that.daylightNightNote,_that.noiseDayLevel,_that.noiseDayDb,_that.noiseDayNote,_that.noiseNightLevel,_that.noiseNightDb,_that.noiseNightNote,_that.hygieneLevel,_that.hygieneNote,_that.waterPressureLevel,_that.waterPressureNote,_that.drainageLevel,_that.drainageNote,_that.landlordImpression,_that.overallRating);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  DateTime createdAt,  DateTime updatedAt,  String? address,  double? longitude,  double? latitude,  int? nearestDoorDistanceMeters,  String? fullAddressText, @JsonKey(fromJson: _rentalTypeFromJson, toJson: _rentalTypeToJson)  RentalType? rentalType, @JsonKey(fromJson: _landlordTypeFromJson, toJson: _landlordTypeToJson)  LandlordType? landlordType, @JsonKey(fromJson: _viewingStatusFromJson, toJson: _viewingStatusToJson)  ViewingStatus viewingStatus,  DateTime? viewingDate,  String? landlordName,  String? landlordPhone,  String? landlordWechat,  String? landlordContactNote,  double? buildingArea,  int? layoutRooms,  int? layoutHalls,  int? layoutBathrooms,  int? floor,  int? totalFloors,  bool? hasElevator, @JsonKey(fromJson: _orientationFromJson, toJson: _orientationToJson)  Orientation? orientation, @JsonKey(fromJson: _decorationLevelFromJson, toJson: _decorationLevelToJson)  DecorationLevel? decorationLevel, @JsonKey(fromJson: _balconyFromJson, toJson: _balconyToJson)  Balcony? balcony, @JsonKey(fromJson: _kitchenTypeFromJson, toJson: _kitchenTypeToJson)  KitchenType? kitchenType,  int? bathroomCount, @JsonKey(fromJson: _bathroomTypeFromJson, toJson: _bathroomTypeToJson)  BathroomType? bathroomType,  bool? bathroomWetDrySeparated,  double? monthlyRent,  int? depositMonths,  int? paymentCycleMonths, @JsonKey(fromJson: _billingMethodFromJson, toJson: _billingMethodToJson)  BillingMethod? waterBillingMethod,  double? waterUnitPrice,  double? waterMonthlyEstimate, @JsonKey(fromJson: _billingMethodFromJson, toJson: _billingMethodToJson)  BillingMethod? electricityBillingMethod,  double? electricityUnitPrice,  double? electricityMonthlyEstimate, @JsonKey(fromJson: _agencyFeeTypeFromJson, toJson: _agencyFeeTypeToJson)  AgencyFeeType? agencyFeeType,  double? agencyFeeValue,  int? minLeaseMonths,  DateTime? availableFrom,  int? daylightDayLevel,  double? daylightDayLux,  String? daylightDayNote,  int? daylightNightLevel,  double? daylightNightLux,  String? daylightNightNote,  int? noiseDayLevel,  double? noiseDayDb,  String? noiseDayNote,  int? noiseNightLevel,  double? noiseNightDb,  String? noiseNightNote,  int? hygieneLevel,  String? hygieneNote,  int? waterPressureLevel,  String? waterPressureNote,  int? drainageLevel,  String? drainageNote,  String? landlordImpression,  int? overallRating)?  $default,) {final _that = this;
switch (_that) {
case _BackupListing() when $default != null:
return $default(_that.id,_that.name,_that.createdAt,_that.updatedAt,_that.address,_that.longitude,_that.latitude,_that.nearestDoorDistanceMeters,_that.fullAddressText,_that.rentalType,_that.landlordType,_that.viewingStatus,_that.viewingDate,_that.landlordName,_that.landlordPhone,_that.landlordWechat,_that.landlordContactNote,_that.buildingArea,_that.layoutRooms,_that.layoutHalls,_that.layoutBathrooms,_that.floor,_that.totalFloors,_that.hasElevator,_that.orientation,_that.decorationLevel,_that.balcony,_that.kitchenType,_that.bathroomCount,_that.bathroomType,_that.bathroomWetDrySeparated,_that.monthlyRent,_that.depositMonths,_that.paymentCycleMonths,_that.waterBillingMethod,_that.waterUnitPrice,_that.waterMonthlyEstimate,_that.electricityBillingMethod,_that.electricityUnitPrice,_that.electricityMonthlyEstimate,_that.agencyFeeType,_that.agencyFeeValue,_that.minLeaseMonths,_that.availableFrom,_that.daylightDayLevel,_that.daylightDayLux,_that.daylightDayNote,_that.daylightNightLevel,_that.daylightNightLux,_that.daylightNightNote,_that.noiseDayLevel,_that.noiseDayDb,_that.noiseDayNote,_that.noiseNightLevel,_that.noiseNightDb,_that.noiseNightNote,_that.hygieneLevel,_that.hygieneNote,_that.waterPressureLevel,_that.waterPressureNote,_that.drainageLevel,_that.drainageNote,_that.landlordImpression,_that.overallRating);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BackupListing implements BackupListing {
  const _BackupListing({required this.id, required this.name, required this.createdAt, required this.updatedAt, this.address, this.longitude, this.latitude, this.nearestDoorDistanceMeters, this.fullAddressText, @JsonKey(fromJson: _rentalTypeFromJson, toJson: _rentalTypeToJson) this.rentalType, @JsonKey(fromJson: _landlordTypeFromJson, toJson: _landlordTypeToJson) this.landlordType, @JsonKey(fromJson: _viewingStatusFromJson, toJson: _viewingStatusToJson) required this.viewingStatus, this.viewingDate, this.landlordName, this.landlordPhone, this.landlordWechat, this.landlordContactNote, this.buildingArea, this.layoutRooms, this.layoutHalls, this.layoutBathrooms, this.floor, this.totalFloors, this.hasElevator, @JsonKey(fromJson: _orientationFromJson, toJson: _orientationToJson) this.orientation, @JsonKey(fromJson: _decorationLevelFromJson, toJson: _decorationLevelToJson) this.decorationLevel, @JsonKey(fromJson: _balconyFromJson, toJson: _balconyToJson) this.balcony, @JsonKey(fromJson: _kitchenTypeFromJson, toJson: _kitchenTypeToJson) this.kitchenType, this.bathroomCount, @JsonKey(fromJson: _bathroomTypeFromJson, toJson: _bathroomTypeToJson) this.bathroomType, this.bathroomWetDrySeparated, this.monthlyRent, this.depositMonths, this.paymentCycleMonths, @JsonKey(fromJson: _billingMethodFromJson, toJson: _billingMethodToJson) this.waterBillingMethod, this.waterUnitPrice, this.waterMonthlyEstimate, @JsonKey(fromJson: _billingMethodFromJson, toJson: _billingMethodToJson) this.electricityBillingMethod, this.electricityUnitPrice, this.electricityMonthlyEstimate, @JsonKey(fromJson: _agencyFeeTypeFromJson, toJson: _agencyFeeTypeToJson) this.agencyFeeType, this.agencyFeeValue, this.minLeaseMonths, this.availableFrom, this.daylightDayLevel, this.daylightDayLux, this.daylightDayNote, this.daylightNightLevel, this.daylightNightLux, this.daylightNightNote, this.noiseDayLevel, this.noiseDayDb, this.noiseDayNote, this.noiseNightLevel, this.noiseNightDb, this.noiseNightNote, this.hygieneLevel, this.hygieneNote, this.waterPressureLevel, this.waterPressureNote, this.drainageLevel, this.drainageNote, this.landlordImpression, this.overallRating});
  factory _BackupListing.fromJson(Map<String, dynamic> json) => _$BackupListingFromJson(json);

@override final  int id;
@override final  String name;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  String? address;
@override final  double? longitude;
@override final  double? latitude;
@override final  int? nearestDoorDistanceMeters;
@override final  String? fullAddressText;
@override@JsonKey(fromJson: _rentalTypeFromJson, toJson: _rentalTypeToJson) final  RentalType? rentalType;
@override@JsonKey(fromJson: _landlordTypeFromJson, toJson: _landlordTypeToJson) final  LandlordType? landlordType;
@override@JsonKey(fromJson: _viewingStatusFromJson, toJson: _viewingStatusToJson) final  ViewingStatus viewingStatus;
@override final  DateTime? viewingDate;
@override final  String? landlordName;
@override final  String? landlordPhone;
@override final  String? landlordWechat;
@override final  String? landlordContactNote;
@override final  double? buildingArea;
@override final  int? layoutRooms;
@override final  int? layoutHalls;
@override final  int? layoutBathrooms;
@override final  int? floor;
@override final  int? totalFloors;
@override final  bool? hasElevator;
@override@JsonKey(fromJson: _orientationFromJson, toJson: _orientationToJson) final  Orientation? orientation;
@override@JsonKey(fromJson: _decorationLevelFromJson, toJson: _decorationLevelToJson) final  DecorationLevel? decorationLevel;
@override@JsonKey(fromJson: _balconyFromJson, toJson: _balconyToJson) final  Balcony? balcony;
@override@JsonKey(fromJson: _kitchenTypeFromJson, toJson: _kitchenTypeToJson) final  KitchenType? kitchenType;
@override final  int? bathroomCount;
@override@JsonKey(fromJson: _bathroomTypeFromJson, toJson: _bathroomTypeToJson) final  BathroomType? bathroomType;
@override final  bool? bathroomWetDrySeparated;
@override final  double? monthlyRent;
@override final  int? depositMonths;
@override final  int? paymentCycleMonths;
@override@JsonKey(fromJson: _billingMethodFromJson, toJson: _billingMethodToJson) final  BillingMethod? waterBillingMethod;
@override final  double? waterUnitPrice;
@override final  double? waterMonthlyEstimate;
@override@JsonKey(fromJson: _billingMethodFromJson, toJson: _billingMethodToJson) final  BillingMethod? electricityBillingMethod;
@override final  double? electricityUnitPrice;
@override final  double? electricityMonthlyEstimate;
@override@JsonKey(fromJson: _agencyFeeTypeFromJson, toJson: _agencyFeeTypeToJson) final  AgencyFeeType? agencyFeeType;
@override final  double? agencyFeeValue;
@override final  int? minLeaseMonths;
@override final  DateTime? availableFrom;
@override final  int? daylightDayLevel;
@override final  double? daylightDayLux;
@override final  String? daylightDayNote;
@override final  int? daylightNightLevel;
@override final  double? daylightNightLux;
@override final  String? daylightNightNote;
@override final  int? noiseDayLevel;
@override final  double? noiseDayDb;
@override final  String? noiseDayNote;
@override final  int? noiseNightLevel;
@override final  double? noiseNightDb;
@override final  String? noiseNightNote;
@override final  int? hygieneLevel;
@override final  String? hygieneNote;
@override final  int? waterPressureLevel;
@override final  String? waterPressureNote;
@override final  int? drainageLevel;
@override final  String? drainageNote;
@override final  String? landlordImpression;
@override final  int? overallRating;

/// Create a copy of BackupListing
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BackupListingCopyWith<_BackupListing> get copyWith => __$BackupListingCopyWithImpl<_BackupListing>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BackupListingToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BackupListing&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.address, address) || other.address == address)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.nearestDoorDistanceMeters, nearestDoorDistanceMeters) || other.nearestDoorDistanceMeters == nearestDoorDistanceMeters)&&(identical(other.fullAddressText, fullAddressText) || other.fullAddressText == fullAddressText)&&(identical(other.rentalType, rentalType) || other.rentalType == rentalType)&&(identical(other.landlordType, landlordType) || other.landlordType == landlordType)&&(identical(other.viewingStatus, viewingStatus) || other.viewingStatus == viewingStatus)&&(identical(other.viewingDate, viewingDate) || other.viewingDate == viewingDate)&&(identical(other.landlordName, landlordName) || other.landlordName == landlordName)&&(identical(other.landlordPhone, landlordPhone) || other.landlordPhone == landlordPhone)&&(identical(other.landlordWechat, landlordWechat) || other.landlordWechat == landlordWechat)&&(identical(other.landlordContactNote, landlordContactNote) || other.landlordContactNote == landlordContactNote)&&(identical(other.buildingArea, buildingArea) || other.buildingArea == buildingArea)&&(identical(other.layoutRooms, layoutRooms) || other.layoutRooms == layoutRooms)&&(identical(other.layoutHalls, layoutHalls) || other.layoutHalls == layoutHalls)&&(identical(other.layoutBathrooms, layoutBathrooms) || other.layoutBathrooms == layoutBathrooms)&&(identical(other.floor, floor) || other.floor == floor)&&(identical(other.totalFloors, totalFloors) || other.totalFloors == totalFloors)&&(identical(other.hasElevator, hasElevator) || other.hasElevator == hasElevator)&&(identical(other.orientation, orientation) || other.orientation == orientation)&&(identical(other.decorationLevel, decorationLevel) || other.decorationLevel == decorationLevel)&&(identical(other.balcony, balcony) || other.balcony == balcony)&&(identical(other.kitchenType, kitchenType) || other.kitchenType == kitchenType)&&(identical(other.bathroomCount, bathroomCount) || other.bathroomCount == bathroomCount)&&(identical(other.bathroomType, bathroomType) || other.bathroomType == bathroomType)&&(identical(other.bathroomWetDrySeparated, bathroomWetDrySeparated) || other.bathroomWetDrySeparated == bathroomWetDrySeparated)&&(identical(other.monthlyRent, monthlyRent) || other.monthlyRent == monthlyRent)&&(identical(other.depositMonths, depositMonths) || other.depositMonths == depositMonths)&&(identical(other.paymentCycleMonths, paymentCycleMonths) || other.paymentCycleMonths == paymentCycleMonths)&&(identical(other.waterBillingMethod, waterBillingMethod) || other.waterBillingMethod == waterBillingMethod)&&(identical(other.waterUnitPrice, waterUnitPrice) || other.waterUnitPrice == waterUnitPrice)&&(identical(other.waterMonthlyEstimate, waterMonthlyEstimate) || other.waterMonthlyEstimate == waterMonthlyEstimate)&&(identical(other.electricityBillingMethod, electricityBillingMethod) || other.electricityBillingMethod == electricityBillingMethod)&&(identical(other.electricityUnitPrice, electricityUnitPrice) || other.electricityUnitPrice == electricityUnitPrice)&&(identical(other.electricityMonthlyEstimate, electricityMonthlyEstimate) || other.electricityMonthlyEstimate == electricityMonthlyEstimate)&&(identical(other.agencyFeeType, agencyFeeType) || other.agencyFeeType == agencyFeeType)&&(identical(other.agencyFeeValue, agencyFeeValue) || other.agencyFeeValue == agencyFeeValue)&&(identical(other.minLeaseMonths, minLeaseMonths) || other.minLeaseMonths == minLeaseMonths)&&(identical(other.availableFrom, availableFrom) || other.availableFrom == availableFrom)&&(identical(other.daylightDayLevel, daylightDayLevel) || other.daylightDayLevel == daylightDayLevel)&&(identical(other.daylightDayLux, daylightDayLux) || other.daylightDayLux == daylightDayLux)&&(identical(other.daylightDayNote, daylightDayNote) || other.daylightDayNote == daylightDayNote)&&(identical(other.daylightNightLevel, daylightNightLevel) || other.daylightNightLevel == daylightNightLevel)&&(identical(other.daylightNightLux, daylightNightLux) || other.daylightNightLux == daylightNightLux)&&(identical(other.daylightNightNote, daylightNightNote) || other.daylightNightNote == daylightNightNote)&&(identical(other.noiseDayLevel, noiseDayLevel) || other.noiseDayLevel == noiseDayLevel)&&(identical(other.noiseDayDb, noiseDayDb) || other.noiseDayDb == noiseDayDb)&&(identical(other.noiseDayNote, noiseDayNote) || other.noiseDayNote == noiseDayNote)&&(identical(other.noiseNightLevel, noiseNightLevel) || other.noiseNightLevel == noiseNightLevel)&&(identical(other.noiseNightDb, noiseNightDb) || other.noiseNightDb == noiseNightDb)&&(identical(other.noiseNightNote, noiseNightNote) || other.noiseNightNote == noiseNightNote)&&(identical(other.hygieneLevel, hygieneLevel) || other.hygieneLevel == hygieneLevel)&&(identical(other.hygieneNote, hygieneNote) || other.hygieneNote == hygieneNote)&&(identical(other.waterPressureLevel, waterPressureLevel) || other.waterPressureLevel == waterPressureLevel)&&(identical(other.waterPressureNote, waterPressureNote) || other.waterPressureNote == waterPressureNote)&&(identical(other.drainageLevel, drainageLevel) || other.drainageLevel == drainageLevel)&&(identical(other.drainageNote, drainageNote) || other.drainageNote == drainageNote)&&(identical(other.landlordImpression, landlordImpression) || other.landlordImpression == landlordImpression)&&(identical(other.overallRating, overallRating) || other.overallRating == overallRating));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,name,createdAt,updatedAt,address,longitude,latitude,nearestDoorDistanceMeters,fullAddressText,rentalType,landlordType,viewingStatus,viewingDate,landlordName,landlordPhone,landlordWechat,landlordContactNote,buildingArea,layoutRooms,layoutHalls,layoutBathrooms,floor,totalFloors,hasElevator,orientation,decorationLevel,balcony,kitchenType,bathroomCount,bathroomType,bathroomWetDrySeparated,monthlyRent,depositMonths,paymentCycleMonths,waterBillingMethod,waterUnitPrice,waterMonthlyEstimate,electricityBillingMethod,electricityUnitPrice,electricityMonthlyEstimate,agencyFeeType,agencyFeeValue,minLeaseMonths,availableFrom,daylightDayLevel,daylightDayLux,daylightDayNote,daylightNightLevel,daylightNightLux,daylightNightNote,noiseDayLevel,noiseDayDb,noiseDayNote,noiseNightLevel,noiseNightDb,noiseNightNote,hygieneLevel,hygieneNote,waterPressureLevel,waterPressureNote,drainageLevel,drainageNote,landlordImpression,overallRating]);
}

@override
String toString() {
    return 'BackupListing(id: $id, name: $name, createdAt: $createdAt, updatedAt: $updatedAt, address: $address, longitude: $longitude, latitude: $latitude, nearestDoorDistanceMeters: $nearestDoorDistanceMeters, fullAddressText: $fullAddressText, rentalType: $rentalType, landlordType: $landlordType, viewingStatus: $viewingStatus, viewingDate: $viewingDate, landlordName: $landlordName, landlordPhone: $landlordPhone, landlordWechat: $landlordWechat, landlordContactNote: $landlordContactNote, buildingArea: $buildingArea, layoutRooms: $layoutRooms, layoutHalls: $layoutHalls, layoutBathrooms: $layoutBathrooms, floor: $floor, totalFloors: $totalFloors, hasElevator: $hasElevator, orientation: $orientation, decorationLevel: $decorationLevel, balcony: $balcony, kitchenType: $kitchenType, bathroomCount: $bathroomCount, bathroomType: $bathroomType, bathroomWetDrySeparated: $bathroomWetDrySeparated, monthlyRent: $monthlyRent, depositMonths: $depositMonths, paymentCycleMonths: $paymentCycleMonths, waterBillingMethod: $waterBillingMethod, waterUnitPrice: $waterUnitPrice, waterMonthlyEstimate: $waterMonthlyEstimate, electricityBillingMethod: $electricityBillingMethod, electricityUnitPrice: $electricityUnitPrice, electricityMonthlyEstimate: $electricityMonthlyEstimate, agencyFeeType: $agencyFeeType, agencyFeeValue: $agencyFeeValue, minLeaseMonths: $minLeaseMonths, availableFrom: $availableFrom, daylightDayLevel: $daylightDayLevel, daylightDayLux: $daylightDayLux, daylightDayNote: $daylightDayNote, daylightNightLevel: $daylightNightLevel, daylightNightLux: $daylightNightLux, daylightNightNote: $daylightNightNote, noiseDayLevel: $noiseDayLevel, noiseDayDb: $noiseDayDb, noiseDayNote: $noiseDayNote, noiseNightLevel: $noiseNightLevel, noiseNightDb: $noiseNightDb, noiseNightNote: $noiseNightNote, hygieneLevel: $hygieneLevel, hygieneNote: $hygieneNote, waterPressureLevel: $waterPressureLevel, waterPressureNote: $waterPressureNote, drainageLevel: $drainageLevel, drainageNote: $drainageNote, landlordImpression: $landlordImpression, overallRating: $overallRating)';
}


}

/// @nodoc
abstract mixin class _$BackupListingCopyWith<$Res> implements $BackupListingCopyWith<$Res> {
  factory _$BackupListingCopyWith(_BackupListing value, $Res Function(_BackupListing) _then) = __$BackupListingCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, DateTime createdAt, DateTime updatedAt, String? address, double? longitude, double? latitude, int? nearestDoorDistanceMeters, String? fullAddressText,@JsonKey(fromJson: _rentalTypeFromJson, toJson: _rentalTypeToJson) RentalType? rentalType,@JsonKey(fromJson: _landlordTypeFromJson, toJson: _landlordTypeToJson) LandlordType? landlordType,@JsonKey(fromJson: _viewingStatusFromJson, toJson: _viewingStatusToJson) ViewingStatus viewingStatus, DateTime? viewingDate, String? landlordName, String? landlordPhone, String? landlordWechat, String? landlordContactNote, double? buildingArea, int? layoutRooms, int? layoutHalls, int? layoutBathrooms, int? floor, int? totalFloors, bool? hasElevator,@JsonKey(fromJson: _orientationFromJson, toJson: _orientationToJson) Orientation? orientation,@JsonKey(fromJson: _decorationLevelFromJson, toJson: _decorationLevelToJson) DecorationLevel? decorationLevel,@JsonKey(fromJson: _balconyFromJson, toJson: _balconyToJson) Balcony? balcony,@JsonKey(fromJson: _kitchenTypeFromJson, toJson: _kitchenTypeToJson) KitchenType? kitchenType, int? bathroomCount,@JsonKey(fromJson: _bathroomTypeFromJson, toJson: _bathroomTypeToJson) BathroomType? bathroomType, bool? bathroomWetDrySeparated, double? monthlyRent, int? depositMonths, int? paymentCycleMonths,@JsonKey(fromJson: _billingMethodFromJson, toJson: _billingMethodToJson) BillingMethod? waterBillingMethod, double? waterUnitPrice, double? waterMonthlyEstimate,@JsonKey(fromJson: _billingMethodFromJson, toJson: _billingMethodToJson) BillingMethod? electricityBillingMethod, double? electricityUnitPrice, double? electricityMonthlyEstimate,@JsonKey(fromJson: _agencyFeeTypeFromJson, toJson: _agencyFeeTypeToJson) AgencyFeeType? agencyFeeType, double? agencyFeeValue, int? minLeaseMonths, DateTime? availableFrom, int? daylightDayLevel, double? daylightDayLux, String? daylightDayNote, int? daylightNightLevel, double? daylightNightLux, String? daylightNightNote, int? noiseDayLevel, double? noiseDayDb, String? noiseDayNote, int? noiseNightLevel, double? noiseNightDb, String? noiseNightNote, int? hygieneLevel, String? hygieneNote, int? waterPressureLevel, String? waterPressureNote, int? drainageLevel, String? drainageNote, String? landlordImpression, int? overallRating
});




}
/// @nodoc
class __$BackupListingCopyWithImpl<$Res>
    implements _$BackupListingCopyWith<$Res> {
  __$BackupListingCopyWithImpl(this._self, this._then);

  final _BackupListing _self;
  final $Res Function(_BackupListing) _then;

/// Create a copy of BackupListing
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? createdAt = null,Object? updatedAt = null,Object? address = freezed,Object? longitude = freezed,Object? latitude = freezed,Object? nearestDoorDistanceMeters = freezed,Object? fullAddressText = freezed,Object? rentalType = freezed,Object? landlordType = freezed,Object? viewingStatus = null,Object? viewingDate = freezed,Object? landlordName = freezed,Object? landlordPhone = freezed,Object? landlordWechat = freezed,Object? landlordContactNote = freezed,Object? buildingArea = freezed,Object? layoutRooms = freezed,Object? layoutHalls = freezed,Object? layoutBathrooms = freezed,Object? floor = freezed,Object? totalFloors = freezed,Object? hasElevator = freezed,Object? orientation = freezed,Object? decorationLevel = freezed,Object? balcony = freezed,Object? kitchenType = freezed,Object? bathroomCount = freezed,Object? bathroomType = freezed,Object? bathroomWetDrySeparated = freezed,Object? monthlyRent = freezed,Object? depositMonths = freezed,Object? paymentCycleMonths = freezed,Object? waterBillingMethod = freezed,Object? waterUnitPrice = freezed,Object? waterMonthlyEstimate = freezed,Object? electricityBillingMethod = freezed,Object? electricityUnitPrice = freezed,Object? electricityMonthlyEstimate = freezed,Object? agencyFeeType = freezed,Object? agencyFeeValue = freezed,Object? minLeaseMonths = freezed,Object? availableFrom = freezed,Object? daylightDayLevel = freezed,Object? daylightDayLux = freezed,Object? daylightDayNote = freezed,Object? daylightNightLevel = freezed,Object? daylightNightLux = freezed,Object? daylightNightNote = freezed,Object? noiseDayLevel = freezed,Object? noiseDayDb = freezed,Object? noiseDayNote = freezed,Object? noiseNightLevel = freezed,Object? noiseNightDb = freezed,Object? noiseNightNote = freezed,Object? hygieneLevel = freezed,Object? hygieneNote = freezed,Object? waterPressureLevel = freezed,Object? waterPressureNote = freezed,Object? drainageLevel = freezed,Object? drainageNote = freezed,Object? landlordImpression = freezed,Object? overallRating = freezed,}) {
  return _then(_BackupListing(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,longitude: freezed == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double?,latitude: freezed == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double?,nearestDoorDistanceMeters: freezed == nearestDoorDistanceMeters ? _self.nearestDoorDistanceMeters : nearestDoorDistanceMeters // ignore: cast_nullable_to_non_nullable
as int?,fullAddressText: freezed == fullAddressText ? _self.fullAddressText : fullAddressText // ignore: cast_nullable_to_non_nullable
as String?,rentalType: freezed == rentalType ? _self.rentalType : rentalType // ignore: cast_nullable_to_non_nullable
as RentalType?,landlordType: freezed == landlordType ? _self.landlordType : landlordType // ignore: cast_nullable_to_non_nullable
as LandlordType?,viewingStatus: null == viewingStatus ? _self.viewingStatus : viewingStatus // ignore: cast_nullable_to_non_nullable
as ViewingStatus,viewingDate: freezed == viewingDate ? _self.viewingDate : viewingDate // ignore: cast_nullable_to_non_nullable
as DateTime?,landlordName: freezed == landlordName ? _self.landlordName : landlordName // ignore: cast_nullable_to_non_nullable
as String?,landlordPhone: freezed == landlordPhone ? _self.landlordPhone : landlordPhone // ignore: cast_nullable_to_non_nullable
as String?,landlordWechat: freezed == landlordWechat ? _self.landlordWechat : landlordWechat // ignore: cast_nullable_to_non_nullable
as String?,landlordContactNote: freezed == landlordContactNote ? _self.landlordContactNote : landlordContactNote // ignore: cast_nullable_to_non_nullable
as String?,buildingArea: freezed == buildingArea ? _self.buildingArea : buildingArea // ignore: cast_nullable_to_non_nullable
as double?,layoutRooms: freezed == layoutRooms ? _self.layoutRooms : layoutRooms // ignore: cast_nullable_to_non_nullable
as int?,layoutHalls: freezed == layoutHalls ? _self.layoutHalls : layoutHalls // ignore: cast_nullable_to_non_nullable
as int?,layoutBathrooms: freezed == layoutBathrooms ? _self.layoutBathrooms : layoutBathrooms // ignore: cast_nullable_to_non_nullable
as int?,floor: freezed == floor ? _self.floor : floor // ignore: cast_nullable_to_non_nullable
as int?,totalFloors: freezed == totalFloors ? _self.totalFloors : totalFloors // ignore: cast_nullable_to_non_nullable
as int?,hasElevator: freezed == hasElevator ? _self.hasElevator : hasElevator // ignore: cast_nullable_to_non_nullable
as bool?,orientation: freezed == orientation ? _self.orientation : orientation // ignore: cast_nullable_to_non_nullable
as Orientation?,decorationLevel: freezed == decorationLevel ? _self.decorationLevel : decorationLevel // ignore: cast_nullable_to_non_nullable
as DecorationLevel?,balcony: freezed == balcony ? _self.balcony : balcony // ignore: cast_nullable_to_non_nullable
as Balcony?,kitchenType: freezed == kitchenType ? _self.kitchenType : kitchenType // ignore: cast_nullable_to_non_nullable
as KitchenType?,bathroomCount: freezed == bathroomCount ? _self.bathroomCount : bathroomCount // ignore: cast_nullable_to_non_nullable
as int?,bathroomType: freezed == bathroomType ? _self.bathroomType : bathroomType // ignore: cast_nullable_to_non_nullable
as BathroomType?,bathroomWetDrySeparated: freezed == bathroomWetDrySeparated ? _self.bathroomWetDrySeparated : bathroomWetDrySeparated // ignore: cast_nullable_to_non_nullable
as bool?,monthlyRent: freezed == monthlyRent ? _self.monthlyRent : monthlyRent // ignore: cast_nullable_to_non_nullable
as double?,depositMonths: freezed == depositMonths ? _self.depositMonths : depositMonths // ignore: cast_nullable_to_non_nullable
as int?,paymentCycleMonths: freezed == paymentCycleMonths ? _self.paymentCycleMonths : paymentCycleMonths // ignore: cast_nullable_to_non_nullable
as int?,waterBillingMethod: freezed == waterBillingMethod ? _self.waterBillingMethod : waterBillingMethod // ignore: cast_nullable_to_non_nullable
as BillingMethod?,waterUnitPrice: freezed == waterUnitPrice ? _self.waterUnitPrice : waterUnitPrice // ignore: cast_nullable_to_non_nullable
as double?,waterMonthlyEstimate: freezed == waterMonthlyEstimate ? _self.waterMonthlyEstimate : waterMonthlyEstimate // ignore: cast_nullable_to_non_nullable
as double?,electricityBillingMethod: freezed == electricityBillingMethod ? _self.electricityBillingMethod : electricityBillingMethod // ignore: cast_nullable_to_non_nullable
as BillingMethod?,electricityUnitPrice: freezed == electricityUnitPrice ? _self.electricityUnitPrice : electricityUnitPrice // ignore: cast_nullable_to_non_nullable
as double?,electricityMonthlyEstimate: freezed == electricityMonthlyEstimate ? _self.electricityMonthlyEstimate : electricityMonthlyEstimate // ignore: cast_nullable_to_non_nullable
as double?,agencyFeeType: freezed == agencyFeeType ? _self.agencyFeeType : agencyFeeType // ignore: cast_nullable_to_non_nullable
as AgencyFeeType?,agencyFeeValue: freezed == agencyFeeValue ? _self.agencyFeeValue : agencyFeeValue // ignore: cast_nullable_to_non_nullable
as double?,minLeaseMonths: freezed == minLeaseMonths ? _self.minLeaseMonths : minLeaseMonths // ignore: cast_nullable_to_non_nullable
as int?,availableFrom: freezed == availableFrom ? _self.availableFrom : availableFrom // ignore: cast_nullable_to_non_nullable
as DateTime?,daylightDayLevel: freezed == daylightDayLevel ? _self.daylightDayLevel : daylightDayLevel // ignore: cast_nullable_to_non_nullable
as int?,daylightDayLux: freezed == daylightDayLux ? _self.daylightDayLux : daylightDayLux // ignore: cast_nullable_to_non_nullable
as double?,daylightDayNote: freezed == daylightDayNote ? _self.daylightDayNote : daylightDayNote // ignore: cast_nullable_to_non_nullable
as String?,daylightNightLevel: freezed == daylightNightLevel ? _self.daylightNightLevel : daylightNightLevel // ignore: cast_nullable_to_non_nullable
as int?,daylightNightLux: freezed == daylightNightLux ? _self.daylightNightLux : daylightNightLux // ignore: cast_nullable_to_non_nullable
as double?,daylightNightNote: freezed == daylightNightNote ? _self.daylightNightNote : daylightNightNote // ignore: cast_nullable_to_non_nullable
as String?,noiseDayLevel: freezed == noiseDayLevel ? _self.noiseDayLevel : noiseDayLevel // ignore: cast_nullable_to_non_nullable
as int?,noiseDayDb: freezed == noiseDayDb ? _self.noiseDayDb : noiseDayDb // ignore: cast_nullable_to_non_nullable
as double?,noiseDayNote: freezed == noiseDayNote ? _self.noiseDayNote : noiseDayNote // ignore: cast_nullable_to_non_nullable
as String?,noiseNightLevel: freezed == noiseNightLevel ? _self.noiseNightLevel : noiseNightLevel // ignore: cast_nullable_to_non_nullable
as int?,noiseNightDb: freezed == noiseNightDb ? _self.noiseNightDb : noiseNightDb // ignore: cast_nullable_to_non_nullable
as double?,noiseNightNote: freezed == noiseNightNote ? _self.noiseNightNote : noiseNightNote // ignore: cast_nullable_to_non_nullable
as String?,hygieneLevel: freezed == hygieneLevel ? _self.hygieneLevel : hygieneLevel // ignore: cast_nullable_to_non_nullable
as int?,hygieneNote: freezed == hygieneNote ? _self.hygieneNote : hygieneNote // ignore: cast_nullable_to_non_nullable
as String?,waterPressureLevel: freezed == waterPressureLevel ? _self.waterPressureLevel : waterPressureLevel // ignore: cast_nullable_to_non_nullable
as int?,waterPressureNote: freezed == waterPressureNote ? _self.waterPressureNote : waterPressureNote // ignore: cast_nullable_to_non_nullable
as String?,drainageLevel: freezed == drainageLevel ? _self.drainageLevel : drainageLevel // ignore: cast_nullable_to_non_nullable
as int?,drainageNote: freezed == drainageNote ? _self.drainageNote : drainageNote // ignore: cast_nullable_to_non_nullable
as String?,landlordImpression: freezed == landlordImpression ? _self.landlordImpression : landlordImpression // ignore: cast_nullable_to_non_nullable
as String?,overallRating: freezed == overallRating ? _self.overallRating : overallRating // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$BackupExtraFee {

 int get id; int get listingId; int get position; String get name; double? get amount;@JsonKey(fromJson: _feePeriodFromJson, toJson: _feePeriodToJson) FeePeriod? get period;
/// Create a copy of BackupExtraFee
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupExtraFeeCopyWith<BackupExtraFee> get copyWith => _$BackupExtraFeeCopyWithImpl<BackupExtraFee>(this as BackupExtraFee, _$identity);

  /// Serializes this BackupExtraFee to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BackupExtraFee;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupExtraFee&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.listingId, _this.listingId) || other.listingId == _this.listingId)&&(identical(other.position, _this.position) || other.position == _this.position)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.period, _this.period) || other.period == _this.period));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BackupExtraFee;
  return Object.hash(runtimeType,_this.id,_this.listingId,_this.position,_this.name,_this.amount,_this.period);
}

@override
String toString() {
  final _this = this as BackupExtraFee;
  return 'BackupExtraFee(id: ${_this.id}, listingId: ${_this.listingId}, position: ${_this.position}, name: ${_this.name}, amount: ${_this.amount}, period: ${_this.period})';
}


}

/// @nodoc
abstract mixin class $BackupExtraFeeCopyWith<$Res>  {
  factory $BackupExtraFeeCopyWith(BackupExtraFee value, $Res Function(BackupExtraFee) _then) = _$BackupExtraFeeCopyWithImpl;
@useResult
$Res call({
 int id, int listingId, int position, String name, double? amount,@JsonKey(fromJson: _feePeriodFromJson, toJson: _feePeriodToJson) FeePeriod? period
});




}
/// @nodoc
class _$BackupExtraFeeCopyWithImpl<$Res>
    implements $BackupExtraFeeCopyWith<$Res> {
  _$BackupExtraFeeCopyWithImpl(this._self, this._then);

  final BackupExtraFee _self;
  final $Res Function(BackupExtraFee) _then;

/// Create a copy of BackupExtraFee
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? listingId = null,Object? position = null,Object? name = null,Object? amount = freezed,Object? period = freezed,}) {
  return _then(BackupExtraFee(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,listingId: null == listingId ? _self.listingId : listingId // ignore: cast_nullable_to_non_nullable
as int,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double?,period: freezed == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as FeePeriod?,
  ));
}

}


/// Adds pattern-matching-related methods to [BackupExtraFee].
extension BackupExtraFeePatterns on BackupExtraFee {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BackupExtraFee value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BackupExtraFee() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BackupExtraFee value)  $default,){
final _that = this;
switch (_that) {
case _BackupExtraFee():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BackupExtraFee value)?  $default,){
final _that = this;
switch (_that) {
case _BackupExtraFee() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int listingId,  int position,  String name,  double? amount, @JsonKey(fromJson: _feePeriodFromJson, toJson: _feePeriodToJson)  FeePeriod? period)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BackupExtraFee() when $default != null:
return $default(_that.id,_that.listingId,_that.position,_that.name,_that.amount,_that.period);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int listingId,  int position,  String name,  double? amount, @JsonKey(fromJson: _feePeriodFromJson, toJson: _feePeriodToJson)  FeePeriod? period)  $default,) {final _that = this;
switch (_that) {
case _BackupExtraFee():
return $default(_that.id,_that.listingId,_that.position,_that.name,_that.amount,_that.period);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int listingId,  int position,  String name,  double? amount, @JsonKey(fromJson: _feePeriodFromJson, toJson: _feePeriodToJson)  FeePeriod? period)?  $default,) {final _that = this;
switch (_that) {
case _BackupExtraFee() when $default != null:
return $default(_that.id,_that.listingId,_that.position,_that.name,_that.amount,_that.period);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BackupExtraFee implements BackupExtraFee {
  const _BackupExtraFee({required this.id, required this.listingId, required this.position, required this.name, this.amount, @JsonKey(fromJson: _feePeriodFromJson, toJson: _feePeriodToJson) this.period});
  factory _BackupExtraFee.fromJson(Map<String, dynamic> json) => _$BackupExtraFeeFromJson(json);

@override final  int id;
@override final  int listingId;
@override final  int position;
@override final  String name;
@override final  double? amount;
@override@JsonKey(fromJson: _feePeriodFromJson, toJson: _feePeriodToJson) final  FeePeriod? period;

/// Create a copy of BackupExtraFee
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BackupExtraFeeCopyWith<_BackupExtraFee> get copyWith => __$BackupExtraFeeCopyWithImpl<_BackupExtraFee>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BackupExtraFeeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BackupExtraFee&&(identical(other.id, id) || other.id == id)&&(identical(other.listingId, listingId) || other.listingId == listingId)&&(identical(other.position, position) || other.position == position)&&(identical(other.name, name) || other.name == name)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.period, period) || other.period == period));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,listingId,position,name,amount,period);
}

@override
String toString() {
    return 'BackupExtraFee(id: $id, listingId: $listingId, position: $position, name: $name, amount: $amount, period: $period)';
}


}

/// @nodoc
abstract mixin class _$BackupExtraFeeCopyWith<$Res> implements $BackupExtraFeeCopyWith<$Res> {
  factory _$BackupExtraFeeCopyWith(_BackupExtraFee value, $Res Function(_BackupExtraFee) _then) = __$BackupExtraFeeCopyWithImpl;
@override @useResult
$Res call({
 int id, int listingId, int position, String name, double? amount,@JsonKey(fromJson: _feePeriodFromJson, toJson: _feePeriodToJson) FeePeriod? period
});




}
/// @nodoc
class __$BackupExtraFeeCopyWithImpl<$Res>
    implements _$BackupExtraFeeCopyWith<$Res> {
  __$BackupExtraFeeCopyWithImpl(this._self, this._then);

  final _BackupExtraFee _self;
  final $Res Function(_BackupExtraFee) _then;

/// Create a copy of BackupExtraFee
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? listingId = null,Object? position = null,Object? name = null,Object? amount = freezed,Object? period = freezed,}) {
  return _then(_BackupExtraFee(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,listingId: null == listingId ? _self.listingId : listingId // ignore: cast_nullable_to_non_nullable
as int,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double?,period: freezed == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as FeePeriod?,
  ));
}


}


/// @nodoc
mixin _$BackupSource {

 int get id; int get listingId; int get position; String? get platform; String? get linkOrNote;
/// Create a copy of BackupSource
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupSourceCopyWith<BackupSource> get copyWith => _$BackupSourceCopyWithImpl<BackupSource>(this as BackupSource, _$identity);

  /// Serializes this BackupSource to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BackupSource;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupSource&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.listingId, _this.listingId) || other.listingId == _this.listingId)&&(identical(other.position, _this.position) || other.position == _this.position)&&(identical(other.platform, _this.platform) || other.platform == _this.platform)&&(identical(other.linkOrNote, _this.linkOrNote) || other.linkOrNote == _this.linkOrNote));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BackupSource;
  return Object.hash(runtimeType,_this.id,_this.listingId,_this.position,_this.platform,_this.linkOrNote);
}

@override
String toString() {
  final _this = this as BackupSource;
  return 'BackupSource(id: ${_this.id}, listingId: ${_this.listingId}, position: ${_this.position}, platform: ${_this.platform}, linkOrNote: ${_this.linkOrNote})';
}


}

/// @nodoc
abstract mixin class $BackupSourceCopyWith<$Res>  {
  factory $BackupSourceCopyWith(BackupSource value, $Res Function(BackupSource) _then) = _$BackupSourceCopyWithImpl;
@useResult
$Res call({
 int id, int listingId, int position, String? platform, String? linkOrNote
});




}
/// @nodoc
class _$BackupSourceCopyWithImpl<$Res>
    implements $BackupSourceCopyWith<$Res> {
  _$BackupSourceCopyWithImpl(this._self, this._then);

  final BackupSource _self;
  final $Res Function(BackupSource) _then;

/// Create a copy of BackupSource
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? listingId = null,Object? position = null,Object? platform = freezed,Object? linkOrNote = freezed,}) {
  return _then(BackupSource(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,listingId: null == listingId ? _self.listingId : listingId // ignore: cast_nullable_to_non_nullable
as int,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,platform: freezed == platform ? _self.platform : platform // ignore: cast_nullable_to_non_nullable
as String?,linkOrNote: freezed == linkOrNote ? _self.linkOrNote : linkOrNote // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BackupSource].
extension BackupSourcePatterns on BackupSource {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BackupSource value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BackupSource() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BackupSource value)  $default,){
final _that = this;
switch (_that) {
case _BackupSource():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BackupSource value)?  $default,){
final _that = this;
switch (_that) {
case _BackupSource() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int listingId,  int position,  String? platform,  String? linkOrNote)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BackupSource() when $default != null:
return $default(_that.id,_that.listingId,_that.position,_that.platform,_that.linkOrNote);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int listingId,  int position,  String? platform,  String? linkOrNote)  $default,) {final _that = this;
switch (_that) {
case _BackupSource():
return $default(_that.id,_that.listingId,_that.position,_that.platform,_that.linkOrNote);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int listingId,  int position,  String? platform,  String? linkOrNote)?  $default,) {final _that = this;
switch (_that) {
case _BackupSource() when $default != null:
return $default(_that.id,_that.listingId,_that.position,_that.platform,_that.linkOrNote);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BackupSource implements BackupSource {
  const _BackupSource({required this.id, required this.listingId, required this.position, this.platform, this.linkOrNote});
  factory _BackupSource.fromJson(Map<String, dynamic> json) => _$BackupSourceFromJson(json);

@override final  int id;
@override final  int listingId;
@override final  int position;
@override final  String? platform;
@override final  String? linkOrNote;

/// Create a copy of BackupSource
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BackupSourceCopyWith<_BackupSource> get copyWith => __$BackupSourceCopyWithImpl<_BackupSource>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BackupSourceToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BackupSource&&(identical(other.id, id) || other.id == id)&&(identical(other.listingId, listingId) || other.listingId == listingId)&&(identical(other.position, position) || other.position == position)&&(identical(other.platform, platform) || other.platform == platform)&&(identical(other.linkOrNote, linkOrNote) || other.linkOrNote == linkOrNote));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,listingId,position,platform,linkOrNote);
}

@override
String toString() {
    return 'BackupSource(id: $id, listingId: $listingId, position: $position, platform: $platform, linkOrNote: $linkOrNote)';
}


}

/// @nodoc
abstract mixin class _$BackupSourceCopyWith<$Res> implements $BackupSourceCopyWith<$Res> {
  factory _$BackupSourceCopyWith(_BackupSource value, $Res Function(_BackupSource) _then) = __$BackupSourceCopyWithImpl;
@override @useResult
$Res call({
 int id, int listingId, int position, String? platform, String? linkOrNote
});




}
/// @nodoc
class __$BackupSourceCopyWithImpl<$Res>
    implements _$BackupSourceCopyWith<$Res> {
  __$BackupSourceCopyWithImpl(this._self, this._then);

  final _BackupSource _self;
  final $Res Function(_BackupSource) _then;

/// Create a copy of BackupSource
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? listingId = null,Object? position = null,Object? platform = freezed,Object? linkOrNote = freezed,}) {
  return _then(_BackupSource(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,listingId: null == listingId ? _self.listingId : listingId // ignore: cast_nullable_to_non_nullable
as int,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,platform: freezed == platform ? _self.platform : platform // ignore: cast_nullable_to_non_nullable
as String?,linkOrNote: freezed == linkOrNote ? _self.linkOrNote : linkOrNote // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$BackupAppliance {

 int get id; int get listingId; int get position; String get name; int get quantity;
/// Create a copy of BackupAppliance
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupApplianceCopyWith<BackupAppliance> get copyWith => _$BackupApplianceCopyWithImpl<BackupAppliance>(this as BackupAppliance, _$identity);

  /// Serializes this BackupAppliance to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BackupAppliance;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupAppliance&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.listingId, _this.listingId) || other.listingId == _this.listingId)&&(identical(other.position, _this.position) || other.position == _this.position)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BackupAppliance;
  return Object.hash(runtimeType,_this.id,_this.listingId,_this.position,_this.name,_this.quantity);
}

@override
String toString() {
  final _this = this as BackupAppliance;
  return 'BackupAppliance(id: ${_this.id}, listingId: ${_this.listingId}, position: ${_this.position}, name: ${_this.name}, quantity: ${_this.quantity})';
}


}

/// @nodoc
abstract mixin class $BackupApplianceCopyWith<$Res>  {
  factory $BackupApplianceCopyWith(BackupAppliance value, $Res Function(BackupAppliance) _then) = _$BackupApplianceCopyWithImpl;
@useResult
$Res call({
 int id, int listingId, int position, String name, int quantity
});




}
/// @nodoc
class _$BackupApplianceCopyWithImpl<$Res>
    implements $BackupApplianceCopyWith<$Res> {
  _$BackupApplianceCopyWithImpl(this._self, this._then);

  final BackupAppliance _self;
  final $Res Function(BackupAppliance) _then;

/// Create a copy of BackupAppliance
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? listingId = null,Object? position = null,Object? name = null,Object? quantity = null,}) {
  return _then(BackupAppliance(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,listingId: null == listingId ? _self.listingId : listingId // ignore: cast_nullable_to_non_nullable
as int,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [BackupAppliance].
extension BackupAppliancePatterns on BackupAppliance {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BackupAppliance value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BackupAppliance() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BackupAppliance value)  $default,){
final _that = this;
switch (_that) {
case _BackupAppliance():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BackupAppliance value)?  $default,){
final _that = this;
switch (_that) {
case _BackupAppliance() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int listingId,  int position,  String name,  int quantity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BackupAppliance() when $default != null:
return $default(_that.id,_that.listingId,_that.position,_that.name,_that.quantity);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int listingId,  int position,  String name,  int quantity)  $default,) {final _that = this;
switch (_that) {
case _BackupAppliance():
return $default(_that.id,_that.listingId,_that.position,_that.name,_that.quantity);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int listingId,  int position,  String name,  int quantity)?  $default,) {final _that = this;
switch (_that) {
case _BackupAppliance() when $default != null:
return $default(_that.id,_that.listingId,_that.position,_that.name,_that.quantity);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BackupAppliance implements BackupAppliance {
  const _BackupAppliance({required this.id, required this.listingId, required this.position, required this.name, required this.quantity});
  factory _BackupAppliance.fromJson(Map<String, dynamic> json) => _$BackupApplianceFromJson(json);

@override final  int id;
@override final  int listingId;
@override final  int position;
@override final  String name;
@override final  int quantity;

/// Create a copy of BackupAppliance
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BackupApplianceCopyWith<_BackupAppliance> get copyWith => __$BackupApplianceCopyWithImpl<_BackupAppliance>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BackupApplianceToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BackupAppliance&&(identical(other.id, id) || other.id == id)&&(identical(other.listingId, listingId) || other.listingId == listingId)&&(identical(other.position, position) || other.position == position)&&(identical(other.name, name) || other.name == name)&&(identical(other.quantity, quantity) || other.quantity == quantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,listingId,position,name,quantity);
}

@override
String toString() {
    return 'BackupAppliance(id: $id, listingId: $listingId, position: $position, name: $name, quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class _$BackupApplianceCopyWith<$Res> implements $BackupApplianceCopyWith<$Res> {
  factory _$BackupApplianceCopyWith(_BackupAppliance value, $Res Function(_BackupAppliance) _then) = __$BackupApplianceCopyWithImpl;
@override @useResult
$Res call({
 int id, int listingId, int position, String name, int quantity
});




}
/// @nodoc
class __$BackupApplianceCopyWithImpl<$Res>
    implements _$BackupApplianceCopyWith<$Res> {
  __$BackupApplianceCopyWithImpl(this._self, this._then);

  final _BackupAppliance _self;
  final $Res Function(_BackupAppliance) _then;

/// Create a copy of BackupAppliance
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? listingId = null,Object? position = null,Object? name = null,Object? quantity = null,}) {
  return _then(_BackupAppliance(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,listingId: null == listingId ? _self.listingId : listingId // ignore: cast_nullable_to_non_nullable
as int,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$BackupPro {

 int get id; int get listingId; int get position; String get content;
/// Create a copy of BackupPro
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupProCopyWith<BackupPro> get copyWith => _$BackupProCopyWithImpl<BackupPro>(this as BackupPro, _$identity);

  /// Serializes this BackupPro to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BackupPro;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupPro&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.listingId, _this.listingId) || other.listingId == _this.listingId)&&(identical(other.position, _this.position) || other.position == _this.position)&&(identical(other.content, _this.content) || other.content == _this.content));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BackupPro;
  return Object.hash(runtimeType,_this.id,_this.listingId,_this.position,_this.content);
}

@override
String toString() {
  final _this = this as BackupPro;
  return 'BackupPro(id: ${_this.id}, listingId: ${_this.listingId}, position: ${_this.position}, content: ${_this.content})';
}


}

/// @nodoc
abstract mixin class $BackupProCopyWith<$Res>  {
  factory $BackupProCopyWith(BackupPro value, $Res Function(BackupPro) _then) = _$BackupProCopyWithImpl;
@useResult
$Res call({
 int id, int listingId, int position, String content
});




}
/// @nodoc
class _$BackupProCopyWithImpl<$Res>
    implements $BackupProCopyWith<$Res> {
  _$BackupProCopyWithImpl(this._self, this._then);

  final BackupPro _self;
  final $Res Function(BackupPro) _then;

/// Create a copy of BackupPro
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? listingId = null,Object? position = null,Object? content = null,}) {
  return _then(BackupPro(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,listingId: null == listingId ? _self.listingId : listingId // ignore: cast_nullable_to_non_nullable
as int,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [BackupPro].
extension BackupProPatterns on BackupPro {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BackupPro value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BackupPro() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BackupPro value)  $default,){
final _that = this;
switch (_that) {
case _BackupPro():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BackupPro value)?  $default,){
final _that = this;
switch (_that) {
case _BackupPro() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int listingId,  int position,  String content)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BackupPro() when $default != null:
return $default(_that.id,_that.listingId,_that.position,_that.content);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int listingId,  int position,  String content)  $default,) {final _that = this;
switch (_that) {
case _BackupPro():
return $default(_that.id,_that.listingId,_that.position,_that.content);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int listingId,  int position,  String content)?  $default,) {final _that = this;
switch (_that) {
case _BackupPro() when $default != null:
return $default(_that.id,_that.listingId,_that.position,_that.content);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BackupPro implements BackupPro {
  const _BackupPro({required this.id, required this.listingId, required this.position, required this.content});
  factory _BackupPro.fromJson(Map<String, dynamic> json) => _$BackupProFromJson(json);

@override final  int id;
@override final  int listingId;
@override final  int position;
@override final  String content;

/// Create a copy of BackupPro
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BackupProCopyWith<_BackupPro> get copyWith => __$BackupProCopyWithImpl<_BackupPro>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BackupProToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BackupPro&&(identical(other.id, id) || other.id == id)&&(identical(other.listingId, listingId) || other.listingId == listingId)&&(identical(other.position, position) || other.position == position)&&(identical(other.content, content) || other.content == content));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,listingId,position,content);
}

@override
String toString() {
    return 'BackupPro(id: $id, listingId: $listingId, position: $position, content: $content)';
}


}

/// @nodoc
abstract mixin class _$BackupProCopyWith<$Res> implements $BackupProCopyWith<$Res> {
  factory _$BackupProCopyWith(_BackupPro value, $Res Function(_BackupPro) _then) = __$BackupProCopyWithImpl;
@override @useResult
$Res call({
 int id, int listingId, int position, String content
});




}
/// @nodoc
class __$BackupProCopyWithImpl<$Res>
    implements _$BackupProCopyWith<$Res> {
  __$BackupProCopyWithImpl(this._self, this._then);

  final _BackupPro _self;
  final $Res Function(_BackupPro) _then;

/// Create a copy of BackupPro
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? listingId = null,Object? position = null,Object? content = null,}) {
  return _then(_BackupPro(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,listingId: null == listingId ? _self.listingId : listingId // ignore: cast_nullable_to_non_nullable
as int,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$BackupCon {

 int get id; int get listingId; int get position; String get content;
/// Create a copy of BackupCon
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupConCopyWith<BackupCon> get copyWith => _$BackupConCopyWithImpl<BackupCon>(this as BackupCon, _$identity);

  /// Serializes this BackupCon to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BackupCon;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupCon&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.listingId, _this.listingId) || other.listingId == _this.listingId)&&(identical(other.position, _this.position) || other.position == _this.position)&&(identical(other.content, _this.content) || other.content == _this.content));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BackupCon;
  return Object.hash(runtimeType,_this.id,_this.listingId,_this.position,_this.content);
}

@override
String toString() {
  final _this = this as BackupCon;
  return 'BackupCon(id: ${_this.id}, listingId: ${_this.listingId}, position: ${_this.position}, content: ${_this.content})';
}


}

/// @nodoc
abstract mixin class $BackupConCopyWith<$Res>  {
  factory $BackupConCopyWith(BackupCon value, $Res Function(BackupCon) _then) = _$BackupConCopyWithImpl;
@useResult
$Res call({
 int id, int listingId, int position, String content
});




}
/// @nodoc
class _$BackupConCopyWithImpl<$Res>
    implements $BackupConCopyWith<$Res> {
  _$BackupConCopyWithImpl(this._self, this._then);

  final BackupCon _self;
  final $Res Function(BackupCon) _then;

/// Create a copy of BackupCon
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? listingId = null,Object? position = null,Object? content = null,}) {
  return _then(BackupCon(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,listingId: null == listingId ? _self.listingId : listingId // ignore: cast_nullable_to_non_nullable
as int,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [BackupCon].
extension BackupConPatterns on BackupCon {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BackupCon value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BackupCon() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BackupCon value)  $default,){
final _that = this;
switch (_that) {
case _BackupCon():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BackupCon value)?  $default,){
final _that = this;
switch (_that) {
case _BackupCon() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int listingId,  int position,  String content)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BackupCon() when $default != null:
return $default(_that.id,_that.listingId,_that.position,_that.content);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int listingId,  int position,  String content)  $default,) {final _that = this;
switch (_that) {
case _BackupCon():
return $default(_that.id,_that.listingId,_that.position,_that.content);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int listingId,  int position,  String content)?  $default,) {final _that = this;
switch (_that) {
case _BackupCon() when $default != null:
return $default(_that.id,_that.listingId,_that.position,_that.content);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BackupCon implements BackupCon {
  const _BackupCon({required this.id, required this.listingId, required this.position, required this.content});
  factory _BackupCon.fromJson(Map<String, dynamic> json) => _$BackupConFromJson(json);

@override final  int id;
@override final  int listingId;
@override final  int position;
@override final  String content;

/// Create a copy of BackupCon
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BackupConCopyWith<_BackupCon> get copyWith => __$BackupConCopyWithImpl<_BackupCon>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BackupConToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BackupCon&&(identical(other.id, id) || other.id == id)&&(identical(other.listingId, listingId) || other.listingId == listingId)&&(identical(other.position, position) || other.position == position)&&(identical(other.content, content) || other.content == content));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,listingId,position,content);
}

@override
String toString() {
    return 'BackupCon(id: $id, listingId: $listingId, position: $position, content: $content)';
}


}

/// @nodoc
abstract mixin class _$BackupConCopyWith<$Res> implements $BackupConCopyWith<$Res> {
  factory _$BackupConCopyWith(_BackupCon value, $Res Function(_BackupCon) _then) = __$BackupConCopyWithImpl;
@override @useResult
$Res call({
 int id, int listingId, int position, String content
});




}
/// @nodoc
class __$BackupConCopyWithImpl<$Res>
    implements _$BackupConCopyWith<$Res> {
  __$BackupConCopyWithImpl(this._self, this._then);

  final _BackupCon _self;
  final $Res Function(_BackupCon) _then;

/// Create a copy of BackupCon
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? listingId = null,Object? position = null,Object? content = null,}) {
  return _then(_BackupCon(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,listingId: null == listingId ? _self.listingId : listingId // ignore: cast_nullable_to_non_nullable
as int,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$BackupMedia {

 int get id; int get listingId; int get position;@JsonKey(fromJson: _mediaKindFromJson, toJson: _mediaKindToJson) MediaKind get kind; String get relativePath; String? get thumbnailRelativePath; bool get isCover;@JsonKey(fromJson: _spaceTagsFromJson, toJson: _spaceTagsToJson) List<SpaceTag>? get spaceTags; DateTime get createdAt;
/// Create a copy of BackupMedia
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupMediaCopyWith<BackupMedia> get copyWith => _$BackupMediaCopyWithImpl<BackupMedia>(this as BackupMedia, _$identity);

  /// Serializes this BackupMedia to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BackupMedia;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupMedia&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.listingId, _this.listingId) || other.listingId == _this.listingId)&&(identical(other.position, _this.position) || other.position == _this.position)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.relativePath, _this.relativePath) || other.relativePath == _this.relativePath)&&(identical(other.thumbnailRelativePath, _this.thumbnailRelativePath) || other.thumbnailRelativePath == _this.thumbnailRelativePath)&&(identical(other.isCover, _this.isCover) || other.isCover == _this.isCover)&&const DeepCollectionEquality().equals(other.spaceTags, _this.spaceTags)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BackupMedia;
  return Object.hash(runtimeType,_this.id,_this.listingId,_this.position,_this.kind,_this.relativePath,_this.thumbnailRelativePath,_this.isCover,const DeepCollectionEquality().hash(_this.spaceTags),_this.createdAt);
}

@override
String toString() {
  final _this = this as BackupMedia;
  return 'BackupMedia(id: ${_this.id}, listingId: ${_this.listingId}, position: ${_this.position}, kind: ${_this.kind}, relativePath: ${_this.relativePath}, thumbnailRelativePath: ${_this.thumbnailRelativePath}, isCover: ${_this.isCover}, spaceTags: ${_this.spaceTags}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $BackupMediaCopyWith<$Res>  {
  factory $BackupMediaCopyWith(BackupMedia value, $Res Function(BackupMedia) _then) = _$BackupMediaCopyWithImpl;
@useResult
$Res call({
 int id, int listingId, int position,@JsonKey(fromJson: _mediaKindFromJson, toJson: _mediaKindToJson) MediaKind kind, String relativePath, String? thumbnailRelativePath, bool isCover,@JsonKey(fromJson: _spaceTagsFromJson, toJson: _spaceTagsToJson) List<SpaceTag>? spaceTags, DateTime createdAt
});




}
/// @nodoc
class _$BackupMediaCopyWithImpl<$Res>
    implements $BackupMediaCopyWith<$Res> {
  _$BackupMediaCopyWithImpl(this._self, this._then);

  final BackupMedia _self;
  final $Res Function(BackupMedia) _then;

/// Create a copy of BackupMedia
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? listingId = null,Object? position = null,Object? kind = null,Object? relativePath = null,Object? thumbnailRelativePath = freezed,Object? isCover = null,Object? spaceTags = freezed,Object? createdAt = null,}) {
  return _then(BackupMedia(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,listingId: null == listingId ? _self.listingId : listingId // ignore: cast_nullable_to_non_nullable
as int,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as MediaKind,relativePath: null == relativePath ? _self.relativePath : relativePath // ignore: cast_nullable_to_non_nullable
as String,thumbnailRelativePath: freezed == thumbnailRelativePath ? _self.thumbnailRelativePath : thumbnailRelativePath // ignore: cast_nullable_to_non_nullable
as String?,isCover: null == isCover ? _self.isCover : isCover // ignore: cast_nullable_to_non_nullable
as bool,spaceTags: freezed == spaceTags ? _self.spaceTags : spaceTags // ignore: cast_nullable_to_non_nullable
as List<SpaceTag>?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [BackupMedia].
extension BackupMediaPatterns on BackupMedia {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BackupMedia value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BackupMedia() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BackupMedia value)  $default,){
final _that = this;
switch (_that) {
case _BackupMedia():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BackupMedia value)?  $default,){
final _that = this;
switch (_that) {
case _BackupMedia() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int listingId,  int position, @JsonKey(fromJson: _mediaKindFromJson, toJson: _mediaKindToJson)  MediaKind kind,  String relativePath,  String? thumbnailRelativePath,  bool isCover, @JsonKey(fromJson: _spaceTagsFromJson, toJson: _spaceTagsToJson)  List<SpaceTag>? spaceTags,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BackupMedia() when $default != null:
return $default(_that.id,_that.listingId,_that.position,_that.kind,_that.relativePath,_that.thumbnailRelativePath,_that.isCover,_that.spaceTags,_that.createdAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int listingId,  int position, @JsonKey(fromJson: _mediaKindFromJson, toJson: _mediaKindToJson)  MediaKind kind,  String relativePath,  String? thumbnailRelativePath,  bool isCover, @JsonKey(fromJson: _spaceTagsFromJson, toJson: _spaceTagsToJson)  List<SpaceTag>? spaceTags,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _BackupMedia():
return $default(_that.id,_that.listingId,_that.position,_that.kind,_that.relativePath,_that.thumbnailRelativePath,_that.isCover,_that.spaceTags,_that.createdAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int listingId,  int position, @JsonKey(fromJson: _mediaKindFromJson, toJson: _mediaKindToJson)  MediaKind kind,  String relativePath,  String? thumbnailRelativePath,  bool isCover, @JsonKey(fromJson: _spaceTagsFromJson, toJson: _spaceTagsToJson)  List<SpaceTag>? spaceTags,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _BackupMedia() when $default != null:
return $default(_that.id,_that.listingId,_that.position,_that.kind,_that.relativePath,_that.thumbnailRelativePath,_that.isCover,_that.spaceTags,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BackupMedia implements BackupMedia {
  const _BackupMedia({required this.id, required this.listingId, required this.position, @JsonKey(fromJson: _mediaKindFromJson, toJson: _mediaKindToJson) required this.kind, required this.relativePath, this.thumbnailRelativePath, required this.isCover, @JsonKey(fromJson: _spaceTagsFromJson, toJson: _spaceTagsToJson)  List<SpaceTag>? spaceTags, required this.createdAt}): _spaceTags = spaceTags;
  factory _BackupMedia.fromJson(Map<String, dynamic> json) => _$BackupMediaFromJson(json);

@override final  int id;
@override final  int listingId;
@override final  int position;
@override@JsonKey(fromJson: _mediaKindFromJson, toJson: _mediaKindToJson) final  MediaKind kind;
@override final  String relativePath;
@override final  String? thumbnailRelativePath;
@override final  bool isCover;
 final  List<SpaceTag>? _spaceTags;
@override@JsonKey(fromJson: _spaceTagsFromJson, toJson: _spaceTagsToJson) List<SpaceTag>? get spaceTags {
  final value = _spaceTags;
  if (value == null) return null;
  if (_spaceTags is EqualUnmodifiableListView) return _spaceTags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  DateTime createdAt;

/// Create a copy of BackupMedia
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BackupMediaCopyWith<_BackupMedia> get copyWith => __$BackupMediaCopyWithImpl<_BackupMedia>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BackupMediaToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BackupMedia&&(identical(other.id, id) || other.id == id)&&(identical(other.listingId, listingId) || other.listingId == listingId)&&(identical(other.position, position) || other.position == position)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.relativePath, relativePath) || other.relativePath == relativePath)&&(identical(other.thumbnailRelativePath, thumbnailRelativePath) || other.thumbnailRelativePath == thumbnailRelativePath)&&(identical(other.isCover, isCover) || other.isCover == isCover)&&const DeepCollectionEquality().equals(other.spaceTags, _spaceTags)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,listingId,position,kind,relativePath,thumbnailRelativePath,isCover,const DeepCollectionEquality().hash(_spaceTags),createdAt);
}

@override
String toString() {
    return 'BackupMedia(id: $id, listingId: $listingId, position: $position, kind: $kind, relativePath: $relativePath, thumbnailRelativePath: $thumbnailRelativePath, isCover: $isCover, spaceTags: $spaceTags, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$BackupMediaCopyWith<$Res> implements $BackupMediaCopyWith<$Res> {
  factory _$BackupMediaCopyWith(_BackupMedia value, $Res Function(_BackupMedia) _then) = __$BackupMediaCopyWithImpl;
@override @useResult
$Res call({
 int id, int listingId, int position,@JsonKey(fromJson: _mediaKindFromJson, toJson: _mediaKindToJson) MediaKind kind, String relativePath, String? thumbnailRelativePath, bool isCover,@JsonKey(fromJson: _spaceTagsFromJson, toJson: _spaceTagsToJson) List<SpaceTag>? spaceTags, DateTime createdAt
});




}
/// @nodoc
class __$BackupMediaCopyWithImpl<$Res>
    implements _$BackupMediaCopyWith<$Res> {
  __$BackupMediaCopyWithImpl(this._self, this._then);

  final _BackupMedia _self;
  final $Res Function(_BackupMedia) _then;

/// Create a copy of BackupMedia
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? listingId = null,Object? position = null,Object? kind = null,Object? relativePath = null,Object? thumbnailRelativePath = freezed,Object? isCover = null,Object? spaceTags = freezed,Object? createdAt = null,}) {
  return _then(_BackupMedia(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,listingId: null == listingId ? _self.listingId : listingId // ignore: cast_nullable_to_non_nullable
as int,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as MediaKind,relativePath: null == relativePath ? _self.relativePath : relativePath // ignore: cast_nullable_to_non_nullable
as String,thumbnailRelativePath: freezed == thumbnailRelativePath ? _self.thumbnailRelativePath : thumbnailRelativePath // ignore: cast_nullable_to_non_nullable
as String?,isCover: null == isCover ? _self.isCover : isCover // ignore: cast_nullable_to_non_nullable
as bool,spaceTags: freezed == spaceTags ? _self._spaceTags : spaceTags // ignore: cast_nullable_to_non_nullable
as List<SpaceTag>?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$BackupGroup {

 int get id; String get name; DateTime get createdAt;
/// Create a copy of BackupGroup
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupGroupCopyWith<BackupGroup> get copyWith => _$BackupGroupCopyWithImpl<BackupGroup>(this as BackupGroup, _$identity);

  /// Serializes this BackupGroup to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BackupGroup;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupGroup&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BackupGroup;
  return Object.hash(runtimeType,_this.id,_this.name,_this.createdAt);
}

@override
String toString() {
  final _this = this as BackupGroup;
  return 'BackupGroup(id: ${_this.id}, name: ${_this.name}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $BackupGroupCopyWith<$Res>  {
  factory $BackupGroupCopyWith(BackupGroup value, $Res Function(BackupGroup) _then) = _$BackupGroupCopyWithImpl;
@useResult
$Res call({
 int id, String name, DateTime createdAt
});




}
/// @nodoc
class _$BackupGroupCopyWithImpl<$Res>
    implements $BackupGroupCopyWith<$Res> {
  _$BackupGroupCopyWithImpl(this._self, this._then);

  final BackupGroup _self;
  final $Res Function(BackupGroup) _then;

/// Create a copy of BackupGroup
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? createdAt = null,}) {
  return _then(BackupGroup(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [BackupGroup].
extension BackupGroupPatterns on BackupGroup {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BackupGroup value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BackupGroup() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BackupGroup value)  $default,){
final _that = this;
switch (_that) {
case _BackupGroup():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BackupGroup value)?  $default,){
final _that = this;
switch (_that) {
case _BackupGroup() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BackupGroup() when $default != null:
return $default(_that.id,_that.name,_that.createdAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _BackupGroup():
return $default(_that.id,_that.name,_that.createdAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _BackupGroup() when $default != null:
return $default(_that.id,_that.name,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BackupGroup implements BackupGroup {
  const _BackupGroup({required this.id, required this.name, required this.createdAt});
  factory _BackupGroup.fromJson(Map<String, dynamic> json) => _$BackupGroupFromJson(json);

@override final  int id;
@override final  String name;
@override final  DateTime createdAt;

/// Create a copy of BackupGroup
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BackupGroupCopyWith<_BackupGroup> get copyWith => __$BackupGroupCopyWithImpl<_BackupGroup>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BackupGroupToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BackupGroup&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,createdAt);
}

@override
String toString() {
    return 'BackupGroup(id: $id, name: $name, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$BackupGroupCopyWith<$Res> implements $BackupGroupCopyWith<$Res> {
  factory _$BackupGroupCopyWith(_BackupGroup value, $Res Function(_BackupGroup) _then) = __$BackupGroupCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, DateTime createdAt
});




}
/// @nodoc
class __$BackupGroupCopyWithImpl<$Res>
    implements _$BackupGroupCopyWith<$Res> {
  __$BackupGroupCopyWithImpl(this._self, this._then);

  final _BackupGroup _self;
  final $Res Function(_BackupGroup) _then;

/// Create a copy of BackupGroup
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? createdAt = null,}) {
  return _then(_BackupGroup(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$BackupListingGroup {

 int get id; int get listingId; int get groupId;
/// Create a copy of BackupListingGroup
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupListingGroupCopyWith<BackupListingGroup> get copyWith => _$BackupListingGroupCopyWithImpl<BackupListingGroup>(this as BackupListingGroup, _$identity);

  /// Serializes this BackupListingGroup to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BackupListingGroup;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupListingGroup&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.listingId, _this.listingId) || other.listingId == _this.listingId)&&(identical(other.groupId, _this.groupId) || other.groupId == _this.groupId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BackupListingGroup;
  return Object.hash(runtimeType,_this.id,_this.listingId,_this.groupId);
}

@override
String toString() {
  final _this = this as BackupListingGroup;
  return 'BackupListingGroup(id: ${_this.id}, listingId: ${_this.listingId}, groupId: ${_this.groupId})';
}


}

/// @nodoc
abstract mixin class $BackupListingGroupCopyWith<$Res>  {
  factory $BackupListingGroupCopyWith(BackupListingGroup value, $Res Function(BackupListingGroup) _then) = _$BackupListingGroupCopyWithImpl;
@useResult
$Res call({
 int id, int listingId, int groupId
});




}
/// @nodoc
class _$BackupListingGroupCopyWithImpl<$Res>
    implements $BackupListingGroupCopyWith<$Res> {
  _$BackupListingGroupCopyWithImpl(this._self, this._then);

  final BackupListingGroup _self;
  final $Res Function(BackupListingGroup) _then;

/// Create a copy of BackupListingGroup
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? listingId = null,Object? groupId = null,}) {
  return _then(BackupListingGroup(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,listingId: null == listingId ? _self.listingId : listingId // ignore: cast_nullable_to_non_nullable
as int,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [BackupListingGroup].
extension BackupListingGroupPatterns on BackupListingGroup {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BackupListingGroup value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BackupListingGroup() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BackupListingGroup value)  $default,){
final _that = this;
switch (_that) {
case _BackupListingGroup():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BackupListingGroup value)?  $default,){
final _that = this;
switch (_that) {
case _BackupListingGroup() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int listingId,  int groupId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BackupListingGroup() when $default != null:
return $default(_that.id,_that.listingId,_that.groupId);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int listingId,  int groupId)  $default,) {final _that = this;
switch (_that) {
case _BackupListingGroup():
return $default(_that.id,_that.listingId,_that.groupId);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int listingId,  int groupId)?  $default,) {final _that = this;
switch (_that) {
case _BackupListingGroup() when $default != null:
return $default(_that.id,_that.listingId,_that.groupId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BackupListingGroup implements BackupListingGroup {
  const _BackupListingGroup({required this.id, required this.listingId, required this.groupId});
  factory _BackupListingGroup.fromJson(Map<String, dynamic> json) => _$BackupListingGroupFromJson(json);

@override final  int id;
@override final  int listingId;
@override final  int groupId;

/// Create a copy of BackupListingGroup
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BackupListingGroupCopyWith<_BackupListingGroup> get copyWith => __$BackupListingGroupCopyWithImpl<_BackupListingGroup>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BackupListingGroupToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BackupListingGroup&&(identical(other.id, id) || other.id == id)&&(identical(other.listingId, listingId) || other.listingId == listingId)&&(identical(other.groupId, groupId) || other.groupId == groupId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,listingId,groupId);
}

@override
String toString() {
    return 'BackupListingGroup(id: $id, listingId: $listingId, groupId: $groupId)';
}


}

/// @nodoc
abstract mixin class _$BackupListingGroupCopyWith<$Res> implements $BackupListingGroupCopyWith<$Res> {
  factory _$BackupListingGroupCopyWith(_BackupListingGroup value, $Res Function(_BackupListingGroup) _then) = __$BackupListingGroupCopyWithImpl;
@override @useResult
$Res call({
 int id, int listingId, int groupId
});




}
/// @nodoc
class __$BackupListingGroupCopyWithImpl<$Res>
    implements _$BackupListingGroupCopyWith<$Res> {
  __$BackupListingGroupCopyWithImpl(this._self, this._then);

  final _BackupListingGroup _self;
  final $Res Function(_BackupListingGroup) _then;

/// Create a copy of BackupListingGroup
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? listingId = null,Object? groupId = null,}) {
  return _then(_BackupListingGroup(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,listingId: null == listingId ? _self.listingId : listingId // ignore: cast_nullable_to_non_nullable
as int,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
