/// 逆地理编码的结果：拿到地址，或失败。
sealed class ReverseGeocodeResult {
  const ReverseGeocodeResult();
}

/// 用坐标换回来的地址信息。
final class GeocodedAddress extends ReverseGeocodeResult {
  const GeocodedAddress({
    required this.address,
    required this.fullAddressText,
    required this.nearestDoorDistanceMeters,
  });

  /// 行政区加街道门牌；街道门牌为空时是完整地址原文。
  final String address;

  /// 完整地址原文，详情页可展开查看。
  final String fullAddressText;

  /// 到最近门址的距离（米），用作精度提示；响应没给时为 null。
  final int? nearestDoorDistanceMeters;
}

/// 没有注入天地图 Key，地址回填不可用。
final class ReverseGeocoderNotConfigured extends ReverseGeocodeResult {
  const ReverseGeocoderNotConfigured();
}

/// 请求失败、响应不是成功状态，或响应里没有可用地址。
final class ReverseGeocodeFailed extends ReverseGeocodeResult {
  const ReverseGeocodeFailed();
}

/// 天地图逆地理编码的平台边缘：坐标进，地址信息出。
abstract interface class ReverseGeocoder {
  /// 是否配置了可用的 Key。
  bool get isConfigured;

  Future<ReverseGeocodeResult> reverseGeocode({
    required double longitude,
    required double latitude,
  });
}
