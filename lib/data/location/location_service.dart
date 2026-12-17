/// 定位失败的提示类别。
enum LocationFailureKind {
  /// 权限被拒或没有精准定位：提示去系统设置开启。
  permission,

  /// 定位不可用或超时：只提示未定位。
  unavailable,
}

/// 系统定位的结果：一次精准定位，或四类失败。
sealed class LocationResult {
  const LocationResult();

  /// 失败时属于哪一类提示；成功定位时为 null。
  LocationFailureKind? get failureKind;
}

/// 拿到了精准定位的经纬度。
final class LocationFix extends LocationResult {
  const LocationFix({required this.latitude, required this.longitude});

  final double latitude;
  final double longitude;

  @override
  LocationFailureKind? get failureKind => null;
}

/// 定位权限被拒绝，或已被永久拒绝。
final class LocationPermissionDenied extends LocationResult {
  const LocationPermissionDenied();

  @override
  LocationFailureKind get failureKind => LocationFailureKind.permission;
}

/// 只拿到大致位置，系统没有给出精准定位。
final class LocationNotPrecise extends LocationResult {
  const LocationNotPrecise();

  @override
  LocationFailureKind get failureKind => LocationFailureKind.permission;
}

/// 系统定位服务不可用（例如关闭了系统定位开关）。
final class LocationUnavailable extends LocationResult {
  const LocationUnavailable();

  @override
  LocationFailureKind get failureKind => LocationFailureKind.unavailable;
}

/// 在限定时间内没有拿到位置。
final class LocationTimedOut extends LocationResult {
  const LocationTimedOut();

  @override
  LocationFailureKind get failureKind => LocationFailureKind.unavailable;
}

/// 系统定位的平台边缘：只在用户点「获取位置」或「重新定位」时调用。
abstract interface class LocationService {
  Future<LocationResult> locate();
}
