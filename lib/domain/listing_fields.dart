import 'package:roost/domain/listing_draft.dart';
import 'package:roost/domain/listing_enums.dart';

/// 房源详情和录入表单的五个分区，顺序与 spec 一致。
enum ListingSection { overview, physical, costs, inspection, media }

/// 标量字段的输入与展示类型。
enum ListingFieldKind { text, integer, real, boolean, date, enumeration }

/// 字段登记表里的一条：键、所属分区、类型、单位、可选值和读写方式。
///
/// 录入表单、详情页和对比表都从登记表生成，避免每一处各写一遍字段。
class ListingFieldSpec {
  ListingFieldSpec({
    required this.key,
    required this.section,
    required this.kind,
    required this.read,
    required this.write,
    this.enumValues = const [],
    this.required = false,
    this.clearable = true,
    this.formEditable = true,
    this.unitKey,
    this.minValue,
    this.maxValue,
    this.filledWhen,
  });

  /// 稳定的字段键；界面文案键与它一致。
  final String key;

  final ListingSection section;
  final ListingFieldKind kind;

  /// 从草稿里读出这个字段的当前值。
  final Object? Function(ListingDraft draft) read;

  /// 把界面录入的新值写回草稿。
  final void Function(ListingDraft draft, Object? value) write;

  /// [ListingFieldKind.enumeration] 字段的可选值，顺序即界面上的选项顺序。
  final List<KeyedEnum> enumValues;

  /// 必填字段（目前只有名称）。
  final bool required;

  /// 选中后能否清空回未填；看房状态有默认值，不能清空。
  final bool clearable;

  /// 能否在录入表单里直接编辑。
  ///
  /// 地址、经纬度、完整地址原文和到最近门址的距离只能由定位与逆地理编码写入，
  /// 不能在表单里手填；详情页和对比表仍从登记表读取它们。
  final bool formEditable;

  /// 单位文案的键；没有单位时为空。
  final String? unitKey;

  /// 整数字段的取值范围；为空表示不限制。
  ///
  /// 等级是 1 到 5，综合评分是 1 到 10。表单按它校验，数据库保存前也会再查。
  final int? minValue;
  final int? maxValue;

  /// 自定义「已填」判定；为空时按值非空判定（文本还要去掉空白后非空）。
  ///
  /// 看房状态有默认值「待看」，没改过时不算用户填了这一项。
  final bool Function(ListingDraft draft)? filledWhen;

  bool isFilled(ListingDraft draft) {
    final predicate = filledWhen;
    if (predicate != null) {
      return predicate(draft);
    }
    final value = read(draft);
    if (value == null) {
      return false;
    }
    if (value is String) {
      return value.trim().isNotEmpty;
    }
    return true;
  }
}

/// 地址与定位相关的字段键：由定位与逆地理编码写入，表单里作为一个整体展示。
const Set<String> listingLocationFieldKeys = {
  'address',
  'longitude',
  'latitude',
  'nearestDoorDistanceMeters',
  'fullAddressText',
};

/// 全部已登记的标量字段，按界面展示顺序排列。
final List<ListingFieldSpec> listingFields = List.unmodifiable([
  // 基础概况与区位
  ListingFieldSpec(
    key: 'name',
    section: ListingSection.overview,
    kind: ListingFieldKind.text,
    required: true,
    read: (draft) => draft.name,
    write: (draft, value) => draft.name = (value as String?) ?? '',
  ),
  ListingFieldSpec(
    key: 'address',
    section: ListingSection.overview,
    kind: ListingFieldKind.text,
    formEditable: false,
    read: (draft) => draft.address,
    write: (draft, value) => draft.address = value as String?,
  ),
  ListingFieldSpec(
    key: 'longitude',
    section: ListingSection.overview,
    kind: ListingFieldKind.real,
    formEditable: false,
    read: (draft) => draft.longitude,
    write: (draft, value) => draft.longitude = value as double?,
  ),
  ListingFieldSpec(
    key: 'latitude',
    section: ListingSection.overview,
    kind: ListingFieldKind.real,
    formEditable: false,
    read: (draft) => draft.latitude,
    write: (draft, value) => draft.latitude = value as double?,
  ),
  ListingFieldSpec(
    key: 'nearestDoorDistanceMeters',
    section: ListingSection.overview,
    kind: ListingFieldKind.integer,
    unitKey: 'meter',
    formEditable: false,
    read: (draft) => draft.nearestDoorDistanceMeters,
    write: (draft, value) => draft.nearestDoorDistanceMeters = value as int?,
  ),
  ListingFieldSpec(
    key: 'fullAddressText',
    section: ListingSection.overview,
    kind: ListingFieldKind.text,
    formEditable: false,
    read: (draft) => draft.fullAddressText,
    write: (draft, value) => draft.fullAddressText = value as String?,
  ),
  ListingFieldSpec(
    key: 'rentalType',
    section: ListingSection.overview,
    kind: ListingFieldKind.enumeration,
    enumValues: RentalType.values,
    read: (draft) => draft.rentalType,
    write: (draft, value) => draft.rentalType = value as RentalType?,
  ),
  ListingFieldSpec(
    key: 'landlordType',
    section: ListingSection.overview,
    kind: ListingFieldKind.enumeration,
    enumValues: LandlordType.values,
    read: (draft) => draft.landlordType,
    write: (draft, value) => draft.landlordType = value as LandlordType?,
  ),
  ListingFieldSpec(
    key: 'viewingStatus',
    section: ListingSection.overview,
    kind: ListingFieldKind.enumeration,
    enumValues: ViewingStatus.values,
    read: (draft) => draft.viewingStatus,
    write: (draft, value) =>
        draft.viewingStatus = (value as ViewingStatus?) ?? ViewingStatus.toView,
    clearable: false,
    filledWhen: (draft) => draft.viewingStatus != ViewingStatus.toView,
  ),
  ListingFieldSpec(
    key: 'viewingDate',
    section: ListingSection.overview,
    kind: ListingFieldKind.date,
    read: (draft) => draft.viewingDate,
    write: (draft, value) => draft.viewingDate = value as DateTime?,
  ),
  ListingFieldSpec(
    key: 'landlordName',
    section: ListingSection.overview,
    kind: ListingFieldKind.text,
    read: (draft) => draft.landlordName,
    write: (draft, value) => draft.landlordName = value as String?,
  ),
  ListingFieldSpec(
    key: 'landlordPhone',
    section: ListingSection.overview,
    kind: ListingFieldKind.text,
    read: (draft) => draft.landlordPhone,
    write: (draft, value) => draft.landlordPhone = value as String?,
  ),
  ListingFieldSpec(
    key: 'landlordWechat',
    section: ListingSection.overview,
    kind: ListingFieldKind.text,
    read: (draft) => draft.landlordWechat,
    write: (draft, value) => draft.landlordWechat = value as String?,
  ),
  ListingFieldSpec(
    key: 'landlordContactNote',
    section: ListingSection.overview,
    kind: ListingFieldKind.text,
    read: (draft) => draft.landlordContactNote,
    write: (draft, value) => draft.landlordContactNote = value as String?,
  ),

  // 房屋物理参数
  ListingFieldSpec(
    key: 'buildingArea',
    section: ListingSection.physical,
    kind: ListingFieldKind.real,
    unitKey: 'squareMeter',
    read: (draft) => draft.buildingArea,
    write: (draft, value) => draft.buildingArea = value as double?,
  ),
  ListingFieldSpec(
    key: 'layoutRooms',
    section: ListingSection.physical,
    kind: ListingFieldKind.integer,
    read: (draft) => draft.layoutRooms,
    write: (draft, value) => draft.layoutRooms = value as int?,
  ),
  ListingFieldSpec(
    key: 'layoutHalls',
    section: ListingSection.physical,
    kind: ListingFieldKind.integer,
    read: (draft) => draft.layoutHalls,
    write: (draft, value) => draft.layoutHalls = value as int?,
  ),
  ListingFieldSpec(
    key: 'layoutBathrooms',
    section: ListingSection.physical,
    kind: ListingFieldKind.integer,
    read: (draft) => draft.layoutBathrooms,
    write: (draft, value) => draft.layoutBathrooms = value as int?,
  ),
  ListingFieldSpec(
    key: 'floor',
    section: ListingSection.physical,
    kind: ListingFieldKind.integer,
    unitKey: 'floor',
    read: (draft) => draft.floor,
    write: (draft, value) => draft.floor = value as int?,
  ),
  ListingFieldSpec(
    key: 'totalFloors',
    section: ListingSection.physical,
    kind: ListingFieldKind.integer,
    unitKey: 'floor',
    read: (draft) => draft.totalFloors,
    write: (draft, value) => draft.totalFloors = value as int?,
  ),
  ListingFieldSpec(
    key: 'hasElevator',
    section: ListingSection.physical,
    kind: ListingFieldKind.boolean,
    read: (draft) => draft.hasElevator,
    write: (draft, value) => draft.hasElevator = value as bool?,
  ),
  ListingFieldSpec(
    key: 'orientation',
    section: ListingSection.physical,
    kind: ListingFieldKind.enumeration,
    enumValues: Orientation.values,
    read: (draft) => draft.orientation,
    write: (draft, value) => draft.orientation = value as Orientation?,
  ),
  ListingFieldSpec(
    key: 'decorationLevel',
    section: ListingSection.physical,
    kind: ListingFieldKind.enumeration,
    enumValues: DecorationLevel.values,
    read: (draft) => draft.decorationLevel,
    write: (draft, value) => draft.decorationLevel = value as DecorationLevel?,
  ),
  ListingFieldSpec(
    key: 'balcony',
    section: ListingSection.physical,
    kind: ListingFieldKind.enumeration,
    enumValues: Balcony.values,
    read: (draft) => draft.balcony,
    write: (draft, value) => draft.balcony = value as Balcony?,
  ),
  ListingFieldSpec(
    key: 'kitchenType',
    section: ListingSection.physical,
    kind: ListingFieldKind.enumeration,
    enumValues: KitchenType.values,
    read: (draft) => draft.kitchenType,
    write: (draft, value) => draft.kitchenType = value as KitchenType?,
  ),
  ListingFieldSpec(
    key: 'bathroomCount',
    section: ListingSection.physical,
    kind: ListingFieldKind.integer,
    read: (draft) => draft.bathroomCount,
    write: (draft, value) => draft.bathroomCount = value as int?,
  ),
  ListingFieldSpec(
    key: 'bathroomType',
    section: ListingSection.physical,
    kind: ListingFieldKind.enumeration,
    enumValues: BathroomType.values,
    read: (draft) => draft.bathroomType,
    write: (draft, value) => draft.bathroomType = value as BathroomType?,
  ),
  ListingFieldSpec(
    key: 'bathroomWetDrySeparated',
    section: ListingSection.physical,
    kind: ListingFieldKind.boolean,
    read: (draft) => draft.bathroomWetDrySeparated,
    write: (draft, value) => draft.bathroomWetDrySeparated = value as bool?,
  ),
  // 费用与租约条款
  ListingFieldSpec(
    key: 'monthlyRent',
    section: ListingSection.costs,
    kind: ListingFieldKind.real,
    unitKey: 'yuan',
    read: (draft) => draft.monthlyRent,
    write: (draft, value) => draft.monthlyRent = value as double?,
  ),
  ListingFieldSpec(
    key: 'depositMonths',
    section: ListingSection.costs,
    kind: ListingFieldKind.integer,
    read: (draft) => draft.depositMonths,
    write: (draft, value) => draft.depositMonths = value as int?,
  ),
  ListingFieldSpec(
    key: 'paymentCycleMonths',
    section: ListingSection.costs,
    kind: ListingFieldKind.integer,
    read: (draft) => draft.paymentCycleMonths,
    write: (draft, value) => draft.paymentCycleMonths = value as int?,
  ),
  ListingFieldSpec(
    key: 'waterBillingMethod',
    section: ListingSection.costs,
    kind: ListingFieldKind.enumeration,
    enumValues: BillingMethod.values,
    read: (draft) => draft.waterBillingMethod,
    write: (draft, value) => draft.waterBillingMethod = value as BillingMethod?,
  ),
  ListingFieldSpec(
    key: 'waterUnitPrice',
    section: ListingSection.costs,
    kind: ListingFieldKind.real,
    read: (draft) => draft.waterUnitPrice,
    write: (draft, value) => draft.waterUnitPrice = value as double?,
  ),
  ListingFieldSpec(
    key: 'waterMonthlyEstimate',
    section: ListingSection.costs,
    kind: ListingFieldKind.real,
    unitKey: 'yuan',
    read: (draft) => draft.waterMonthlyEstimate,
    write: (draft, value) => draft.waterMonthlyEstimate = value as double?,
  ),
  ListingFieldSpec(
    key: 'electricityBillingMethod',
    section: ListingSection.costs,
    kind: ListingFieldKind.enumeration,
    enumValues: BillingMethod.values,
    read: (draft) => draft.electricityBillingMethod,
    write: (draft, value) =>
        draft.electricityBillingMethod = value as BillingMethod?,
  ),
  ListingFieldSpec(
    key: 'electricityUnitPrice',
    section: ListingSection.costs,
    kind: ListingFieldKind.real,
    read: (draft) => draft.electricityUnitPrice,
    write: (draft, value) => draft.electricityUnitPrice = value as double?,
  ),
  ListingFieldSpec(
    key: 'electricityMonthlyEstimate',
    section: ListingSection.costs,
    kind: ListingFieldKind.real,
    unitKey: 'yuan',
    read: (draft) => draft.electricityMonthlyEstimate,
    write: (draft, value) =>
        draft.electricityMonthlyEstimate = value as double?,
  ),
  ListingFieldSpec(
    key: 'agencyFeeType',
    section: ListingSection.costs,
    kind: ListingFieldKind.enumeration,
    enumValues: AgencyFeeType.values,
    read: (draft) => draft.agencyFeeType,
    write: (draft, value) => draft.agencyFeeType = value as AgencyFeeType?,
  ),
  ListingFieldSpec(
    key: 'agencyFeeValue',
    section: ListingSection.costs,
    kind: ListingFieldKind.real,
    read: (draft) => draft.agencyFeeValue,
    write: (draft, value) => draft.agencyFeeValue = value as double?,
  ),
  ListingFieldSpec(
    key: 'minLeaseMonths',
    section: ListingSection.costs,
    kind: ListingFieldKind.integer,
    unitKey: 'month',
    read: (draft) => draft.minLeaseMonths,
    write: (draft, value) => draft.minLeaseMonths = value as int?,
  ),
  ListingFieldSpec(
    key: 'availableFrom',
    section: ListingSection.costs,
    kind: ListingFieldKind.date,
    read: (draft) => draft.availableFrom,
    write: (draft, value) => draft.availableFrom = value as DateTime?,
  ),

  // 室内配置与现场验房
  ListingFieldSpec(
    key: 'daylightDayLevel',
    section: ListingSection.inspection,
    kind: ListingFieldKind.integer,
    minValue: 1,
    maxValue: 5,
    read: (draft) => draft.daylightDayLevel,
    write: (draft, value) => draft.daylightDayLevel = value as int?,
  ),
  ListingFieldSpec(
    key: 'daylightDayLux',
    section: ListingSection.inspection,
    kind: ListingFieldKind.real,
    unitKey: 'lux',
    read: (draft) => draft.daylightDayLux,
    write: (draft, value) => draft.daylightDayLux = value as double?,
  ),
  ListingFieldSpec(
    key: 'daylightDayNote',
    section: ListingSection.inspection,
    kind: ListingFieldKind.text,
    read: (draft) => draft.daylightDayNote,
    write: (draft, value) => draft.daylightDayNote = value as String?,
  ),
  ListingFieldSpec(
    key: 'daylightNightLevel',
    section: ListingSection.inspection,
    kind: ListingFieldKind.integer,
    minValue: 1,
    maxValue: 5,
    read: (draft) => draft.daylightNightLevel,
    write: (draft, value) => draft.daylightNightLevel = value as int?,
  ),
  ListingFieldSpec(
    key: 'daylightNightLux',
    section: ListingSection.inspection,
    kind: ListingFieldKind.real,
    unitKey: 'lux',
    read: (draft) => draft.daylightNightLux,
    write: (draft, value) => draft.daylightNightLux = value as double?,
  ),
  ListingFieldSpec(
    key: 'daylightNightNote',
    section: ListingSection.inspection,
    kind: ListingFieldKind.text,
    read: (draft) => draft.daylightNightNote,
    write: (draft, value) => draft.daylightNightNote = value as String?,
  ),
  ListingFieldSpec(
    key: 'noiseDayLevel',
    section: ListingSection.inspection,
    kind: ListingFieldKind.integer,
    minValue: 1,
    maxValue: 5,
    read: (draft) => draft.noiseDayLevel,
    write: (draft, value) => draft.noiseDayLevel = value as int?,
  ),
  ListingFieldSpec(
    key: 'noiseDayDb',
    section: ListingSection.inspection,
    kind: ListingFieldKind.real,
    unitKey: 'decibel',
    read: (draft) => draft.noiseDayDb,
    write: (draft, value) => draft.noiseDayDb = value as double?,
  ),
  ListingFieldSpec(
    key: 'noiseDayNote',
    section: ListingSection.inspection,
    kind: ListingFieldKind.text,
    read: (draft) => draft.noiseDayNote,
    write: (draft, value) => draft.noiseDayNote = value as String?,
  ),
  ListingFieldSpec(
    key: 'noiseNightLevel',
    section: ListingSection.inspection,
    kind: ListingFieldKind.integer,
    minValue: 1,
    maxValue: 5,
    read: (draft) => draft.noiseNightLevel,
    write: (draft, value) => draft.noiseNightLevel = value as int?,
  ),
  ListingFieldSpec(
    key: 'noiseNightDb',
    section: ListingSection.inspection,
    kind: ListingFieldKind.real,
    unitKey: 'decibel',
    read: (draft) => draft.noiseNightDb,
    write: (draft, value) => draft.noiseNightDb = value as double?,
  ),
  ListingFieldSpec(
    key: 'noiseNightNote',
    section: ListingSection.inspection,
    kind: ListingFieldKind.text,
    read: (draft) => draft.noiseNightNote,
    write: (draft, value) => draft.noiseNightNote = value as String?,
  ),
  ListingFieldSpec(
    key: 'hygieneLevel',
    section: ListingSection.inspection,
    kind: ListingFieldKind.integer,
    minValue: 1,
    maxValue: 5,
    read: (draft) => draft.hygieneLevel,
    write: (draft, value) => draft.hygieneLevel = value as int?,
  ),
  ListingFieldSpec(
    key: 'hygieneNote',
    section: ListingSection.inspection,
    kind: ListingFieldKind.text,
    read: (draft) => draft.hygieneNote,
    write: (draft, value) => draft.hygieneNote = value as String?,
  ),
  ListingFieldSpec(
    key: 'waterPressureLevel',
    section: ListingSection.inspection,
    kind: ListingFieldKind.integer,
    minValue: 1,
    maxValue: 5,
    read: (draft) => draft.waterPressureLevel,
    write: (draft, value) => draft.waterPressureLevel = value as int?,
  ),
  ListingFieldSpec(
    key: 'waterPressureNote',
    section: ListingSection.inspection,
    kind: ListingFieldKind.text,
    read: (draft) => draft.waterPressureNote,
    write: (draft, value) => draft.waterPressureNote = value as String?,
  ),
  ListingFieldSpec(
    key: 'drainageLevel',
    section: ListingSection.inspection,
    kind: ListingFieldKind.integer,
    minValue: 1,
    maxValue: 5,
    read: (draft) => draft.drainageLevel,
    write: (draft, value) => draft.drainageLevel = value as int?,
  ),
  ListingFieldSpec(
    key: 'drainageNote',
    section: ListingSection.inspection,
    kind: ListingFieldKind.text,
    read: (draft) => draft.drainageNote,
    write: (draft, value) => draft.drainageNote = value as String?,
  ),

  // 多媒体与主观决策
  ListingFieldSpec(
    key: 'landlordImpression',
    section: ListingSection.media,
    kind: ListingFieldKind.text,
    read: (draft) => draft.landlordImpression,
    write: (draft, value) => draft.landlordImpression = value as String?,
  ),
  ListingFieldSpec(
    key: 'overallRating',
    section: ListingSection.media,
    kind: ListingFieldKind.integer,
    unitKey: 'point',
    minValue: 1,
    maxValue: 10,
    read: (draft) => draft.overallRating,
    write: (draft, value) => draft.overallRating = value as int?,
  ),
]);

/// 某个分区里已登记的标量字段。
List<ListingFieldSpec> listingFieldsIn(ListingSection section) {
  return [
    for (final field in listingFields)
      if (field.section == section) field,
  ];
}

/// 分区里的一项展示内容：一个标量字段，或额外固定费用清单。
sealed class ListingSectionEntry {
  const ListingSectionEntry();
}

class ListingFieldEntry extends ListingSectionEntry {
  const ListingFieldEntry(this.field);

  final ListingFieldSpec field;
}

/// 地址与定位：地址、经纬度、完整地址原文和到最近门址的距离整体展示。
class ListingLocationEntry extends ListingSectionEntry {
  const ListingLocationEntry();
}

/// 照片与视频：媒体列表在表单里导入、打标签、设封面，在详情页分组浏览与删除。
class ListingMediaEntry extends ListingSectionEntry {
  const ListingMediaEntry();
}

class ListingExtraFeesEntry extends ListingSectionEntry {
  const ListingExtraFeesEntry();
}

class ListingAppliancesEntry extends ListingSectionEntry {
  const ListingAppliancesEntry();
}

class ListingProsEntry extends ListingSectionEntry {
  const ListingProsEntry();
}

class ListingConsEntry extends ListingSectionEntry {
  const ListingConsEntry();
}

/// 分区按界面展示顺序排列的条目。
///
/// 标量字段按登记顺序；基础概况与区位分区的地址与定位字段合并成一个定位条目，
/// 排在名称之后；室内配置分区的家电清单排在最前；多媒体与主观决策分区的
/// 优点和缺点列表排在综合评分之前；费用分区的额外固定费用清单排在 `agencyFeeType`
/// 之前，即水费、电费之后、中介费之前。
List<ListingSectionEntry> listingSectionEntries(ListingSection section) {
  final entries = <ListingSectionEntry>[];
  if (section == ListingSection.inspection) {
    entries.add(const ListingAppliancesEntry());
  }
  if (section == ListingSection.media) {
    entries.add(const ListingMediaEntry());
  }
  for (final field in listingFieldsIn(section)) {
    if (field.key == 'address') {
      entries.add(const ListingLocationEntry());
      continue;
    }
    if (listingLocationFieldKeys.contains(field.key)) {
      continue;
    }
    if (section == ListingSection.costs && field.key == 'agencyFeeType') {
      entries.add(const ListingExtraFeesEntry());
    }
    if (section == ListingSection.media && field.key == 'overallRating') {
      entries.add(const ListingProsEntry());
      entries.add(const ListingConsEntry());
    }
    entries.add(ListingFieldEntry(field));
  }
  return entries;
}

/// 一个分区里至少填了一项（标量字段或房源来源）就算已填。
bool listingSectionIsFilled(ListingDraft draft, ListingSection section) {
  if (section == ListingSection.overview &&
      draft.sources.any(isListingSourceFilled)) {
    return true;
  }
  if (section == ListingSection.costs &&
      draft.extraFees.any(isExtraFeeFilled)) {
    return true;
  }
  if (section == ListingSection.inspection &&
      draft.appliances.any(isApplianceFilled)) {
    return true;
  }
  if (section == ListingSection.media &&
      (draft.media.isNotEmpty ||
          draft.pros.any(isShortSentenceFilled) ||
          draft.cons.any(isShortSentenceFilled))) {
    return true;
  }
  return listingFieldsIn(section).any((field) => field.isFilled(draft));
}

/// 已填的分区数（满分为五个分区）。
int filledListingSectionCount(ListingDraft draft) {
  return ListingSection.values
      .where((section) => listingSectionIsFilled(draft, section))
      .length;
}
