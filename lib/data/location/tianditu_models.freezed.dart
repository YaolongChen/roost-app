// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tianditu_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TiandituGeocodeResponse {

@JsonKey(fromJson: _stringOrNull) String? get status;@JsonKey(fromJson: _stringOrNull) String? get msg; TiandituGeocodeResult? get result;
/// Create a copy of TiandituGeocodeResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TiandituGeocodeResponseCopyWith<TiandituGeocodeResponse> get copyWith => _$TiandituGeocodeResponseCopyWithImpl<TiandituGeocodeResponse>(this as TiandituGeocodeResponse, _$identity);

  /// Serializes this TiandituGeocodeResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TiandituGeocodeResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TiandituGeocodeResponse&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.msg, _this.msg) || other.msg == _this.msg)&&(identical(other.result, _this.result) || other.result == _this.result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TiandituGeocodeResponse;
  return Object.hash(runtimeType,_this.status,_this.msg,_this.result);
}

@override
String toString() {
  final _this = this as TiandituGeocodeResponse;
  return 'TiandituGeocodeResponse(status: ${_this.status}, msg: ${_this.msg}, result: ${_this.result})';
}


}

/// @nodoc
abstract mixin class $TiandituGeocodeResponseCopyWith<$Res>  {
  factory $TiandituGeocodeResponseCopyWith(TiandituGeocodeResponse value, $Res Function(TiandituGeocodeResponse) _then) = _$TiandituGeocodeResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _stringOrNull) String? status,@JsonKey(fromJson: _stringOrNull) String? msg, TiandituGeocodeResult? result
});


$TiandituGeocodeResultCopyWith<$Res>? get result;

}
/// @nodoc
class _$TiandituGeocodeResponseCopyWithImpl<$Res>
    implements $TiandituGeocodeResponseCopyWith<$Res> {
  _$TiandituGeocodeResponseCopyWithImpl(this._self, this._then);

  final TiandituGeocodeResponse _self;
  final $Res Function(TiandituGeocodeResponse) _then;

/// Create a copy of TiandituGeocodeResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = freezed,Object? msg = freezed,Object? result = freezed,}) {
  return _then(TiandituGeocodeResponse(
status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,msg: freezed == msg ? _self.msg : msg // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as TiandituGeocodeResult?,
  ));
}
/// Create a copy of TiandituGeocodeResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TiandituGeocodeResultCopyWith<$Res>? get result {
    if (_self.result == null) {
    return null;
  }

  return $TiandituGeocodeResultCopyWith<$Res>(_self.result!, (value) {
    return _then(_self.copyWith(result: value));
  });
}
}


/// Adds pattern-matching-related methods to [TiandituGeocodeResponse].
extension TiandituGeocodeResponsePatterns on TiandituGeocodeResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TiandituGeocodeResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TiandituGeocodeResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TiandituGeocodeResponse value)  $default,){
final _that = this;
switch (_that) {
case _TiandituGeocodeResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TiandituGeocodeResponse value)?  $default,){
final _that = this;
switch (_that) {
case _TiandituGeocodeResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _stringOrNull)  String? status, @JsonKey(fromJson: _stringOrNull)  String? msg,  TiandituGeocodeResult? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TiandituGeocodeResponse() when $default != null:
return $default(_that.status,_that.msg,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _stringOrNull)  String? status, @JsonKey(fromJson: _stringOrNull)  String? msg,  TiandituGeocodeResult? result)  $default,) {final _that = this;
switch (_that) {
case _TiandituGeocodeResponse():
return $default(_that.status,_that.msg,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _stringOrNull)  String? status, @JsonKey(fromJson: _stringOrNull)  String? msg,  TiandituGeocodeResult? result)?  $default,) {final _that = this;
switch (_that) {
case _TiandituGeocodeResponse() when $default != null:
return $default(_that.status,_that.msg,_that.result);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TiandituGeocodeResponse implements TiandituGeocodeResponse {
  const _TiandituGeocodeResponse({@JsonKey(fromJson: _stringOrNull) this.status, @JsonKey(fromJson: _stringOrNull) this.msg, this.result});
  factory _TiandituGeocodeResponse.fromJson(Map<String, dynamic> json) => _$TiandituGeocodeResponseFromJson(json);

@override@JsonKey(fromJson: _stringOrNull) final  String? status;
@override@JsonKey(fromJson: _stringOrNull) final  String? msg;
@override final  TiandituGeocodeResult? result;

/// Create a copy of TiandituGeocodeResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TiandituGeocodeResponseCopyWith<_TiandituGeocodeResponse> get copyWith => __$TiandituGeocodeResponseCopyWithImpl<_TiandituGeocodeResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TiandituGeocodeResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TiandituGeocodeResponse&&(identical(other.status, status) || other.status == status)&&(identical(other.msg, msg) || other.msg == msg)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,status,msg,result);
}

@override
String toString() {
    return 'TiandituGeocodeResponse(status: $status, msg: $msg, result: $result)';
}


}

/// @nodoc
abstract mixin class _$TiandituGeocodeResponseCopyWith<$Res> implements $TiandituGeocodeResponseCopyWith<$Res> {
  factory _$TiandituGeocodeResponseCopyWith(_TiandituGeocodeResponse value, $Res Function(_TiandituGeocodeResponse) _then) = __$TiandituGeocodeResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _stringOrNull) String? status,@JsonKey(fromJson: _stringOrNull) String? msg, TiandituGeocodeResult? result
});


@override $TiandituGeocodeResultCopyWith<$Res>? get result;

}
/// @nodoc
class __$TiandituGeocodeResponseCopyWithImpl<$Res>
    implements _$TiandituGeocodeResponseCopyWith<$Res> {
  __$TiandituGeocodeResponseCopyWithImpl(this._self, this._then);

  final _TiandituGeocodeResponse _self;
  final $Res Function(_TiandituGeocodeResponse) _then;

/// Create a copy of TiandituGeocodeResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = freezed,Object? msg = freezed,Object? result = freezed,}) {
  return _then(_TiandituGeocodeResponse(
status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,msg: freezed == msg ? _self.msg : msg // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as TiandituGeocodeResult?,
  ));
}

/// Create a copy of TiandituGeocodeResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TiandituGeocodeResultCopyWith<$Res>? get result {
    if (_self.result == null) {
    return null;
  }

  return $TiandituGeocodeResultCopyWith<$Res>(_self.result!, (value) {
    return _then(_self.copyWith(result: value));
  });
}
}


/// @nodoc
mixin _$TiandituGeocodeResult {

@JsonKey(name: 'formatted_address') String? get formattedAddress; TiandituAddressComponent? get addressComponent;
/// Create a copy of TiandituGeocodeResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TiandituGeocodeResultCopyWith<TiandituGeocodeResult> get copyWith => _$TiandituGeocodeResultCopyWithImpl<TiandituGeocodeResult>(this as TiandituGeocodeResult, _$identity);

  /// Serializes this TiandituGeocodeResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TiandituGeocodeResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TiandituGeocodeResult&&(identical(other.formattedAddress, _this.formattedAddress) || other.formattedAddress == _this.formattedAddress)&&(identical(other.addressComponent, _this.addressComponent) || other.addressComponent == _this.addressComponent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TiandituGeocodeResult;
  return Object.hash(runtimeType,_this.formattedAddress,_this.addressComponent);
}

@override
String toString() {
  final _this = this as TiandituGeocodeResult;
  return 'TiandituGeocodeResult(formattedAddress: ${_this.formattedAddress}, addressComponent: ${_this.addressComponent})';
}


}

/// @nodoc
abstract mixin class $TiandituGeocodeResultCopyWith<$Res>  {
  factory $TiandituGeocodeResultCopyWith(TiandituGeocodeResult value, $Res Function(TiandituGeocodeResult) _then) = _$TiandituGeocodeResultCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'formatted_address') String? formattedAddress, TiandituAddressComponent? addressComponent
});


$TiandituAddressComponentCopyWith<$Res>? get addressComponent;

}
/// @nodoc
class _$TiandituGeocodeResultCopyWithImpl<$Res>
    implements $TiandituGeocodeResultCopyWith<$Res> {
  _$TiandituGeocodeResultCopyWithImpl(this._self, this._then);

  final TiandituGeocodeResult _self;
  final $Res Function(TiandituGeocodeResult) _then;

/// Create a copy of TiandituGeocodeResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? formattedAddress = freezed,Object? addressComponent = freezed,}) {
  return _then(TiandituGeocodeResult(
formattedAddress: freezed == formattedAddress ? _self.formattedAddress : formattedAddress // ignore: cast_nullable_to_non_nullable
as String?,addressComponent: freezed == addressComponent ? _self.addressComponent : addressComponent // ignore: cast_nullable_to_non_nullable
as TiandituAddressComponent?,
  ));
}
/// Create a copy of TiandituGeocodeResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TiandituAddressComponentCopyWith<$Res>? get addressComponent {
    if (_self.addressComponent == null) {
    return null;
  }

  return $TiandituAddressComponentCopyWith<$Res>(_self.addressComponent!, (value) {
    return _then(_self.copyWith(addressComponent: value));
  });
}
}


/// Adds pattern-matching-related methods to [TiandituGeocodeResult].
extension TiandituGeocodeResultPatterns on TiandituGeocodeResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TiandituGeocodeResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TiandituGeocodeResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TiandituGeocodeResult value)  $default,){
final _that = this;
switch (_that) {
case _TiandituGeocodeResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TiandituGeocodeResult value)?  $default,){
final _that = this;
switch (_that) {
case _TiandituGeocodeResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'formatted_address')  String? formattedAddress,  TiandituAddressComponent? addressComponent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TiandituGeocodeResult() when $default != null:
return $default(_that.formattedAddress,_that.addressComponent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'formatted_address')  String? formattedAddress,  TiandituAddressComponent? addressComponent)  $default,) {final _that = this;
switch (_that) {
case _TiandituGeocodeResult():
return $default(_that.formattedAddress,_that.addressComponent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'formatted_address')  String? formattedAddress,  TiandituAddressComponent? addressComponent)?  $default,) {final _that = this;
switch (_that) {
case _TiandituGeocodeResult() when $default != null:
return $default(_that.formattedAddress,_that.addressComponent);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TiandituGeocodeResult implements TiandituGeocodeResult {
  const _TiandituGeocodeResult({@JsonKey(name: 'formatted_address') this.formattedAddress, this.addressComponent});
  factory _TiandituGeocodeResult.fromJson(Map<String, dynamic> json) => _$TiandituGeocodeResultFromJson(json);

@override@JsonKey(name: 'formatted_address') final  String? formattedAddress;
@override final  TiandituAddressComponent? addressComponent;

/// Create a copy of TiandituGeocodeResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TiandituGeocodeResultCopyWith<_TiandituGeocodeResult> get copyWith => __$TiandituGeocodeResultCopyWithImpl<_TiandituGeocodeResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TiandituGeocodeResultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TiandituGeocodeResult&&(identical(other.formattedAddress, formattedAddress) || other.formattedAddress == formattedAddress)&&(identical(other.addressComponent, addressComponent) || other.addressComponent == addressComponent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,formattedAddress,addressComponent);
}

@override
String toString() {
    return 'TiandituGeocodeResult(formattedAddress: $formattedAddress, addressComponent: $addressComponent)';
}


}

/// @nodoc
abstract mixin class _$TiandituGeocodeResultCopyWith<$Res> implements $TiandituGeocodeResultCopyWith<$Res> {
  factory _$TiandituGeocodeResultCopyWith(_TiandituGeocodeResult value, $Res Function(_TiandituGeocodeResult) _then) = __$TiandituGeocodeResultCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'formatted_address') String? formattedAddress, TiandituAddressComponent? addressComponent
});


@override $TiandituAddressComponentCopyWith<$Res>? get addressComponent;

}
/// @nodoc
class __$TiandituGeocodeResultCopyWithImpl<$Res>
    implements _$TiandituGeocodeResultCopyWith<$Res> {
  __$TiandituGeocodeResultCopyWithImpl(this._self, this._then);

  final _TiandituGeocodeResult _self;
  final $Res Function(_TiandituGeocodeResult) _then;

/// Create a copy of TiandituGeocodeResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? formattedAddress = freezed,Object? addressComponent = freezed,}) {
  return _then(_TiandituGeocodeResult(
formattedAddress: freezed == formattedAddress ? _self.formattedAddress : formattedAddress // ignore: cast_nullable_to_non_nullable
as String?,addressComponent: freezed == addressComponent ? _self.addressComponent : addressComponent // ignore: cast_nullable_to_non_nullable
as TiandituAddressComponent?,
  ));
}

/// Create a copy of TiandituGeocodeResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TiandituAddressComponentCopyWith<$Res>? get addressComponent {
    if (_self.addressComponent == null) {
    return null;
  }

  return $TiandituAddressComponentCopyWith<$Res>(_self.addressComponent!, (value) {
    return _then(_self.copyWith(addressComponent: value));
  });
}
}


/// @nodoc
mixin _$TiandituAddressComponent {

 String? get city; String? get address;@JsonKey(name: 'address_distance', fromJson: _intOrNull) int? get addressDistance;
/// Create a copy of TiandituAddressComponent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TiandituAddressComponentCopyWith<TiandituAddressComponent> get copyWith => _$TiandituAddressComponentCopyWithImpl<TiandituAddressComponent>(this as TiandituAddressComponent, _$identity);

  /// Serializes this TiandituAddressComponent to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TiandituAddressComponent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TiandituAddressComponent&&(identical(other.city, _this.city) || other.city == _this.city)&&(identical(other.address, _this.address) || other.address == _this.address)&&(identical(other.addressDistance, _this.addressDistance) || other.addressDistance == _this.addressDistance));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TiandituAddressComponent;
  return Object.hash(runtimeType,_this.city,_this.address,_this.addressDistance);
}

@override
String toString() {
  final _this = this as TiandituAddressComponent;
  return 'TiandituAddressComponent(city: ${_this.city}, address: ${_this.address}, addressDistance: ${_this.addressDistance})';
}


}

/// @nodoc
abstract mixin class $TiandituAddressComponentCopyWith<$Res>  {
  factory $TiandituAddressComponentCopyWith(TiandituAddressComponent value, $Res Function(TiandituAddressComponent) _then) = _$TiandituAddressComponentCopyWithImpl;
@useResult
$Res call({
 String? city, String? address,@JsonKey(name: 'address_distance', fromJson: _intOrNull) int? addressDistance
});




}
/// @nodoc
class _$TiandituAddressComponentCopyWithImpl<$Res>
    implements $TiandituAddressComponentCopyWith<$Res> {
  _$TiandituAddressComponentCopyWithImpl(this._self, this._then);

  final TiandituAddressComponent _self;
  final $Res Function(TiandituAddressComponent) _then;

/// Create a copy of TiandituAddressComponent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? city = freezed,Object? address = freezed,Object? addressDistance = freezed,}) {
  return _then(TiandituAddressComponent(
city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,addressDistance: freezed == addressDistance ? _self.addressDistance : addressDistance // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [TiandituAddressComponent].
extension TiandituAddressComponentPatterns on TiandituAddressComponent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TiandituAddressComponent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TiandituAddressComponent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TiandituAddressComponent value)  $default,){
final _that = this;
switch (_that) {
case _TiandituAddressComponent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TiandituAddressComponent value)?  $default,){
final _that = this;
switch (_that) {
case _TiandituAddressComponent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? city,  String? address, @JsonKey(name: 'address_distance', fromJson: _intOrNull)  int? addressDistance)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TiandituAddressComponent() when $default != null:
return $default(_that.city,_that.address,_that.addressDistance);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? city,  String? address, @JsonKey(name: 'address_distance', fromJson: _intOrNull)  int? addressDistance)  $default,) {final _that = this;
switch (_that) {
case _TiandituAddressComponent():
return $default(_that.city,_that.address,_that.addressDistance);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? city,  String? address, @JsonKey(name: 'address_distance', fromJson: _intOrNull)  int? addressDistance)?  $default,) {final _that = this;
switch (_that) {
case _TiandituAddressComponent() when $default != null:
return $default(_that.city,_that.address,_that.addressDistance);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TiandituAddressComponent implements TiandituAddressComponent {
  const _TiandituAddressComponent({this.city, this.address, @JsonKey(name: 'address_distance', fromJson: _intOrNull) this.addressDistance});
  factory _TiandituAddressComponent.fromJson(Map<String, dynamic> json) => _$TiandituAddressComponentFromJson(json);

@override final  String? city;
@override final  String? address;
@override@JsonKey(name: 'address_distance', fromJson: _intOrNull) final  int? addressDistance;

/// Create a copy of TiandituAddressComponent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TiandituAddressComponentCopyWith<_TiandituAddressComponent> get copyWith => __$TiandituAddressComponentCopyWithImpl<_TiandituAddressComponent>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TiandituAddressComponentToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TiandituAddressComponent&&(identical(other.city, city) || other.city == city)&&(identical(other.address, address) || other.address == address)&&(identical(other.addressDistance, addressDistance) || other.addressDistance == addressDistance));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,city,address,addressDistance);
}

@override
String toString() {
    return 'TiandituAddressComponent(city: $city, address: $address, addressDistance: $addressDistance)';
}


}

/// @nodoc
abstract mixin class _$TiandituAddressComponentCopyWith<$Res> implements $TiandituAddressComponentCopyWith<$Res> {
  factory _$TiandituAddressComponentCopyWith(_TiandituAddressComponent value, $Res Function(_TiandituAddressComponent) _then) = __$TiandituAddressComponentCopyWithImpl;
@override @useResult
$Res call({
 String? city, String? address,@JsonKey(name: 'address_distance', fromJson: _intOrNull) int? addressDistance
});




}
/// @nodoc
class __$TiandituAddressComponentCopyWithImpl<$Res>
    implements _$TiandituAddressComponentCopyWith<$Res> {
  __$TiandituAddressComponentCopyWithImpl(this._self, this._then);

  final _TiandituAddressComponent _self;
  final $Res Function(_TiandituAddressComponent) _then;

/// Create a copy of TiandituAddressComponent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? city = freezed,Object? address = freezed,Object? addressDistance = freezed,}) {
  return _then(_TiandituAddressComponent(
city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,addressDistance: freezed == addressDistance ? _self.addressDistance : addressDistance // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
