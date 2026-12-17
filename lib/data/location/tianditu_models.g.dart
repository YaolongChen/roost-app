// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tianditu_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TiandituGeocodeResponse _$TiandituGeocodeResponseFromJson(
  Map<String, dynamic> json,
) => _TiandituGeocodeResponse(
  status: _stringOrNull(json['status']),
  msg: _stringOrNull(json['msg']),
  result: json['result'] == null
      ? null
      : TiandituGeocodeResult.fromJson(json['result'] as Map<String, dynamic>),
);

Map<String, dynamic> _$TiandituGeocodeResponseToJson(
  _TiandituGeocodeResponse instance,
) => <String, dynamic>{
  'status': instance.status,
  'msg': instance.msg,
  'result': instance.result,
};

_TiandituGeocodeResult _$TiandituGeocodeResultFromJson(
  Map<String, dynamic> json,
) => _TiandituGeocodeResult(
  formattedAddress: json['formatted_address'] as String?,
  addressComponent: json['addressComponent'] == null
      ? null
      : TiandituAddressComponent.fromJson(
          json['addressComponent'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$TiandituGeocodeResultToJson(
  _TiandituGeocodeResult instance,
) => <String, dynamic>{
  'formatted_address': instance.formattedAddress,
  'addressComponent': instance.addressComponent,
};

_TiandituAddressComponent _$TiandituAddressComponentFromJson(
  Map<String, dynamic> json,
) => _TiandituAddressComponent(
  city: json['city'] as String?,
  address: json['address'] as String?,
  addressDistance: _intOrNull(json['address_distance']),
);

Map<String, dynamic> _$TiandituAddressComponentToJson(
  _TiandituAddressComponent instance,
) => <String, dynamic>{
  'city': instance.city,
  'address': instance.address,
  'address_distance': instance.addressDistance,
};
