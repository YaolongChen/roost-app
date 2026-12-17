import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:roost/data/location/reverse_geocoder.dart';
import 'package:roost/data/location/tianditu_models.dart';

/// 用天地图逆地理编码把经纬度换成地址。
///
/// 接口走 HTTPS；坐标不做偏移转换，平台给什么就发什么。
class TiandituReverseGeocoder implements ReverseGeocoder {
  TiandituReverseGeocoder(
    this._client, {
    required String key,
    Uri? endpoint,
    this.timeout = const Duration(seconds: 10),
  }) : _key = key.trim(),
       _endpoint = endpoint ?? Uri.https('api.tianditu.gov.cn', '/geocoder');

  final http.Client _client;
  final String _key;
  final Uri _endpoint;
  final Duration timeout;

  @override
  bool get isConfigured => _key.isNotEmpty;

  @override
  Future<ReverseGeocodeResult> reverseGeocode({
    required double longitude,
    required double latitude,
  }) async {
    if (!isConfigured) {
      return const ReverseGeocoderNotConfigured();
    }

    final uri = _endpoint.replace(
      queryParameters: {
        'postStr': jsonEncode({'lon': longitude, 'lat': latitude, 'ver': 1}),
        'type': 'geocode',
        'tk': _key,
      },
    );

    try {
      final response = await _client.get(uri).timeout(timeout);
      if (response.statusCode != 200) {
        return const ReverseGeocodeFailed();
      }
      final text = utf8.decode(response.bodyBytes);
      final decoded = jsonDecode(
        text.startsWith('\uFEFF') ? text.substring(1) : text,
      );
      if (decoded is! Map<String, dynamic>) {
        return const ReverseGeocodeFailed();
      }
      final parsed = TiandituGeocodeResponse.fromJson(decoded);
      return _addressFromResponse(parsed);
    } catch (_) {
      return const ReverseGeocodeFailed();
    }
  }

  ReverseGeocodeResult _addressFromResponse(TiandituGeocodeResponse response) {
    final status = response.status?.trim();
    if (status != null && status != '0') {
      return const ReverseGeocodeFailed();
    }
    final result = response.result;
    if (result == null) {
      return const ReverseGeocodeFailed();
    }

    final fullAddressText = result.formattedAddress?.trim() ?? '';
    final city = result.addressComponent?.city?.trim() ?? '';
    final street = result.addressComponent?.address?.trim() ?? '';
    // 地址字段存「行政区 + 街道门牌」；街道门牌为空时退回完整地址原文。
    final address = street.isEmpty ? fullAddressText : '$city$street'.trim();
    if (address.isEmpty) {
      return const ReverseGeocodeFailed();
    }

    final distance = result.addressComponent?.addressDistance;
    return GeocodedAddress(
      address: address,
      fullAddressText: fullAddressText.isEmpty ? address : fullAddressText,
      nearestDoorDistanceMeters: distance != null && distance >= 0
          ? distance
          : null,
    );
  }
}
