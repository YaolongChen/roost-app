import 'package:roost/i18n/strings.g.dart';

/// 所属分组的只读文案：没有分组时显示「未分组」，否则用顿号连接分组名。
String groupNamesLabel(List<String> names) =>
    names.isEmpty ? t.listingsPage.ungrouped : names.join('、');
