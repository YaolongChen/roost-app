/// 整数值不带小数点，其余原样显示。
String formatListingNumber(double value) {
  if (value == value.roundToDouble() && value.abs() < 1e15) {
    return value.toInt().toString();
  }
  return value.toString();
}

/// 金额保留最多两位小数，去掉多余的零。
String formatListingMoney(double value) {
  final rounded = (value * 100).roundToDouble() / 100;
  return formatListingNumber(rounded);
}

/// 日期按 yyyy-MM-dd 显示。
String formatListingDate(DateTime value) {
  final year = value.year.toString().padLeft(4, '0');
  final month = value.month.toString().padLeft(2, '0');
  final day = value.day.toString().padLeft(2, '0');
  return '$year-$month-$day';
}
