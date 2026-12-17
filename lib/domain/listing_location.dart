import 'package:roost/domain/listing_draft.dart';

/// 一条房源的定位状态。
enum ListingLocationStatus {
  /// 没有经纬度：未定位，地址也为空。
  notLocated,

  /// 有经纬度但地址为空：未取得地址。
  addressMissing,

  /// 有经纬度也有地址。
  located,
}

/// 按草稿里的经纬度与地址判断定位状态。
ListingLocationStatus listingLocationStatus(ListingDraft draft) {
  if (draft.longitude == null || draft.latitude == null) {
    return ListingLocationStatus.notLocated;
  }
  if ((draft.address?.trim() ?? '').isEmpty) {
    return ListingLocationStatus.addressMissing;
  }
  return ListingLocationStatus.located;
}

/// 到最近门址的距离超过这个米数，就提示地址可能不准。
const int addressInaccuracyThresholdMeters = 100;

/// 到最近门址的距离是否需要提示地址可能不准。
bool addressMayBeInaccurate(int? nearestDoorDistanceMeters) {
  return nearestDoorDistanceMeters != null &&
      nearestDoorDistanceMeters > addressInaccuracyThresholdMeters;
}
