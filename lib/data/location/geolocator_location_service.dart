import 'dart:async';

import 'package:geolocator/geolocator.dart';
import 'package:roost/data/location/location_service.dart';

/// 用系统定位 API 取当前位置；只接受精准定位。
class GeolocatorLocationService implements LocationService {
  const GeolocatorLocationService({
    this.timeLimit = const Duration(seconds: 15),
  });

  /// 等位置的最长时间。
  final Duration timeLimit;

  @override
  Future<LocationResult> locate() async {
    try {
      if (!await Geolocator.isLocationServiceEnabled()) {
        return const LocationUnavailable();
      }

      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      switch (permission) {
        case LocationPermission.whileInUse:
        case LocationPermission.always:
          break;
        case LocationPermission.denied:
        case LocationPermission.deniedForever:
        case LocationPermission.unableToDetermine:
          return const LocationPermissionDenied();
      }

      // Android 只给大致位置、iOS 关闭精确位置，都按未授权处理。
      final accuracy = await Geolocator.getLocationAccuracy();
      if (accuracy != LocationAccuracyStatus.precise) {
        return const LocationNotPrecise();
      }

      final position = await Geolocator.getCurrentPosition(
        locationSettings: LocationSettings(
          accuracy: LocationAccuracy.best,
          timeLimit: timeLimit,
        ),
      );
      return LocationFix(
        latitude: position.latitude,
        longitude: position.longitude,
      );
    } on TimeoutException {
      return const LocationTimedOut();
    } on PermissionDeniedException {
      return const LocationPermissionDenied();
    } on LocationServiceDisabledException {
      return const LocationUnavailable();
    } catch (_) {
      return const LocationUnavailable();
    }
  }
}
