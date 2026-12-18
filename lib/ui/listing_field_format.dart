import 'package:material_ui/material_ui.dart';
import 'package:roost/domain/listing_draft.dart';
import 'package:roost/domain/listing_enums.dart';
import 'package:roost/domain/listing_fields.dart';
import 'package:roost/i18n/strings.g.dart';
import 'package:roost/ui/listing_enum_labels.dart';
import 'package:roost/ui/listing_field_labels.dart';
import 'package:roost/ui/listing_value_format.dart';

/// 标量字段在详情页与对比表里共用的显示文本：未填显示「未填」，带单位的拼上单位。
String listingFieldValueText(
  BuildContext context,
  ListingFieldSpec field,
  ListingDraft draft,
) {
  final notFilled = context.t.common.notFilled;
  final value = field.read(draft);
  switch (field.kind) {
    case ListingFieldKind.text:
      final text = (value as String?)?.trim() ?? '';
      return text.isEmpty ? notFilled : text;
    case ListingFieldKind.integer:
      if (value == null) {
        return notFilled;
      }
      final unit = listingUnitLabel(field.unitKey);
      return unit == null ? '$value' : '$value $unit';
    case ListingFieldKind.real:
      if (value == null) {
        return notFilled;
      }
      final number = formatListingNumber(value as double);
      final unit = listingUnitLabel(field.unitKey);
      return unit == null ? number : '$number $unit';
    case ListingFieldKind.boolean:
      if (value == null) {
        return notFilled;
      }
      return (value as bool) ? context.t.common.yes : context.t.common.no;
    case ListingFieldKind.date:
      if (value == null) {
        return notFilled;
      }
      return formatListingDate(value as DateTime);
    case ListingFieldKind.enumeration:
      if (value == null) {
        return notFilled;
      }
      return keyedEnumLabel(value as KeyedEnum);
  }
}
