/// 到最近门址的距离超过这个米数，就提示地址可能不准。
const int addressInaccuracyThresholdMeters = 100;

/// 到最近门址的距离是否需要提示地址可能不准。
bool addressMayBeInaccurate(int? nearestDoorDistanceMeters) {
  return nearestDoorDistanceMeters != null &&
      nearestDoorDistanceMeters > addressInaccuracyThresholdMeters;
}
