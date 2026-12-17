import 'package:roost/data/location/location_service.dart';

/// 界面缝测试里的假系统定位：返回预设结果，并记录被调用次数。
class FakeLocationService implements LocationService {
  FakeLocationService(this.result);

  /// 下一次 [locate] 返回的结果；测试可以随时换成新的位置或失败。
  LocationResult result;

  /// [locate] 被调用的次数。
  int calls = 0;

  @override
  Future<LocationResult> locate() async {
    calls++;
    return result;
  }
}
