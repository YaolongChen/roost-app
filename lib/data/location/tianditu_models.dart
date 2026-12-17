import 'package:freezed_annotation/freezed_annotation.dart';

part 'tianditu_models.freezed.dart';
part 'tianditu_models.g.dart';

/// 天地图逆地理编码的原始 JSON 响应。
@freezed
abstract class TiandituGeocodeResponse with _$TiandituGeocodeResponse {
  const factory TiandituGeocodeResponse({
    @JsonKey(fromJson: _stringOrNull) String? status,
    @JsonKey(fromJson: _stringOrNull) String? msg,
    TiandituGeocodeResult? result,
  }) = _TiandituGeocodeResponse;

  factory TiandituGeocodeResponse.fromJson(Map<String, dynamic> json) =>
      _$TiandituGeocodeResponseFromJson(json);
}

/// 逆地理编码响应的 result 部分。
@freezed
abstract class TiandituGeocodeResult with _$TiandituGeocodeResult {
  const factory TiandituGeocodeResult({
    @JsonKey(name: 'formatted_address') String? formattedAddress,
    TiandituAddressComponent? addressComponent,
  }) = _TiandituGeocodeResult;

  factory TiandituGeocodeResult.fromJson(Map<String, dynamic> json) =>
      _$TiandituGeocodeResultFromJson(json);
}

/// 逆地理编码响应里的结构化地址组成。
@freezed
abstract class TiandituAddressComponent with _$TiandituAddressComponent {
  const factory TiandituAddressComponent({
    String? city,
    String? address,
    @JsonKey(name: 'address_distance', fromJson: _intOrNull)
    int? addressDistance,
  }) = _TiandituAddressComponent;

  factory TiandituAddressComponent.fromJson(Map<String, dynamic> json) =>
      _$TiandituAddressComponentFromJson(json);
}

String? _stringOrNull(Object? value) => value?.toString();

int? _intOrNull(Object? value) {
  if (value is int) {
    return value;
  }
  if (value is num) {
    return value.round();
  }
  if (value is String) {
    return int.tryParse(value.trim());
  }
  return null;
}
