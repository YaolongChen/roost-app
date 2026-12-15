// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ListingsTable extends Listings with TableInfo<$ListingsTable, Listing> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ListingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _addressMeta = const VerificationMeta(
    'address',
  );
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _longitudeMeta = const VerificationMeta(
    'longitude',
  );
  @override
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
    'longitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _latitudeMeta = const VerificationMeta(
    'latitude',
  );
  @override
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
    'latitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nearestDoorDistanceMetersMeta =
      const VerificationMeta('nearestDoorDistanceMeters');
  @override
  late final GeneratedColumn<int> nearestDoorDistanceMeters =
      GeneratedColumn<int>(
        'nearest_door_distance_meters',
        aliasedName,
        true,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _fullAddressTextMeta = const VerificationMeta(
    'fullAddressText',
  );
  @override
  late final GeneratedColumn<String> fullAddressText = GeneratedColumn<String>(
    'full_address_text',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<RentalType?, String> rentalType =
      GeneratedColumn<String>(
        'rental_type',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<RentalType?>($ListingsTable.$converterrentalType);
  @override
  late final GeneratedColumnWithTypeConverter<LandlordType?, String>
  landlordType = GeneratedColumn<String>(
    'landlord_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<LandlordType?>($ListingsTable.$converterlandlordType);
  @override
  late final GeneratedColumnWithTypeConverter<ViewingStatus, String>
  viewingStatus = GeneratedColumn<String>(
    'viewing_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<ViewingStatus>($ListingsTable.$converterviewingStatus);
  static const VerificationMeta _viewingDateMeta = const VerificationMeta(
    'viewingDate',
  );
  @override
  late final GeneratedColumn<DateTime> viewingDate = GeneratedColumn<DateTime>(
    'viewing_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _landlordNameMeta = const VerificationMeta(
    'landlordName',
  );
  @override
  late final GeneratedColumn<String> landlordName = GeneratedColumn<String>(
    'landlord_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _landlordPhoneMeta = const VerificationMeta(
    'landlordPhone',
  );
  @override
  late final GeneratedColumn<String> landlordPhone = GeneratedColumn<String>(
    'landlord_phone',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _landlordWechatMeta = const VerificationMeta(
    'landlordWechat',
  );
  @override
  late final GeneratedColumn<String> landlordWechat = GeneratedColumn<String>(
    'landlord_wechat',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _landlordContactNoteMeta =
      const VerificationMeta('landlordContactNote');
  @override
  late final GeneratedColumn<String> landlordContactNote =
      GeneratedColumn<String>(
        'landlord_contact_note',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _buildingAreaMeta = const VerificationMeta(
    'buildingArea',
  );
  @override
  late final GeneratedColumn<double> buildingArea = GeneratedColumn<double>(
    'building_area',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _layoutRoomsMeta = const VerificationMeta(
    'layoutRooms',
  );
  @override
  late final GeneratedColumn<int> layoutRooms = GeneratedColumn<int>(
    'layout_rooms',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _layoutHallsMeta = const VerificationMeta(
    'layoutHalls',
  );
  @override
  late final GeneratedColumn<int> layoutHalls = GeneratedColumn<int>(
    'layout_halls',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _layoutBathroomsMeta = const VerificationMeta(
    'layoutBathrooms',
  );
  @override
  late final GeneratedColumn<int> layoutBathrooms = GeneratedColumn<int>(
    'layout_bathrooms',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _floorMeta = const VerificationMeta('floor');
  @override
  late final GeneratedColumn<int> floor = GeneratedColumn<int>(
    'floor',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _totalFloorsMeta = const VerificationMeta(
    'totalFloors',
  );
  @override
  late final GeneratedColumn<int> totalFloors = GeneratedColumn<int>(
    'total_floors',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _hasElevatorMeta = const VerificationMeta(
    'hasElevator',
  );
  @override
  late final GeneratedColumn<bool> hasElevator = GeneratedColumn<bool>(
    'has_elevator',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("has_elevator" IN (0, 1))',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<Orientation?, String>
  orientation = GeneratedColumn<String>(
    'orientation',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<Orientation?>($ListingsTable.$converterorientation);
  @override
  late final GeneratedColumnWithTypeConverter<DecorationLevel?, String>
  decorationLevel = GeneratedColumn<String>(
    'decoration_level',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<DecorationLevel?>($ListingsTable.$converterdecorationLevel);
  @override
  late final GeneratedColumnWithTypeConverter<Balcony?, String> balcony =
      GeneratedColumn<String>(
        'balcony',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<Balcony?>($ListingsTable.$converterbalcony);
  @override
  late final GeneratedColumnWithTypeConverter<KitchenType?, String>
  kitchenType = GeneratedColumn<String>(
    'kitchen_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<KitchenType?>($ListingsTable.$converterkitchenType);
  static const VerificationMeta _bathroomCountMeta = const VerificationMeta(
    'bathroomCount',
  );
  @override
  late final GeneratedColumn<int> bathroomCount = GeneratedColumn<int>(
    'bathroom_count',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<BathroomType?, String>
  bathroomType = GeneratedColumn<String>(
    'bathroom_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<BathroomType?>($ListingsTable.$converterbathroomType);
  static const VerificationMeta _bathroomWetDrySeparatedMeta =
      const VerificationMeta('bathroomWetDrySeparated');
  @override
  late final GeneratedColumn<bool> bathroomWetDrySeparated =
      GeneratedColumn<bool>(
        'bathroom_wet_dry_separated',
        aliasedName,
        true,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("bathroom_wet_dry_separated" IN (0, 1))',
        ),
      );
  static const VerificationMeta _monthlyRentMeta = const VerificationMeta(
    'monthlyRent',
  );
  @override
  late final GeneratedColumn<double> monthlyRent = GeneratedColumn<double>(
    'monthly_rent',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _depositMonthsMeta = const VerificationMeta(
    'depositMonths',
  );
  @override
  late final GeneratedColumn<int> depositMonths = GeneratedColumn<int>(
    'deposit_months',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _paymentCycleMonthsMeta =
      const VerificationMeta('paymentCycleMonths');
  @override
  late final GeneratedColumn<int> paymentCycleMonths = GeneratedColumn<int>(
    'payment_cycle_months',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<BillingMethod?, String>
  waterBillingMethod = GeneratedColumn<String>(
    'water_billing_method',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<BillingMethod?>($ListingsTable.$converterwaterBillingMethod);
  static const VerificationMeta _waterUnitPriceMeta = const VerificationMeta(
    'waterUnitPrice',
  );
  @override
  late final GeneratedColumn<double> waterUnitPrice = GeneratedColumn<double>(
    'water_unit_price',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _waterMonthlyEstimateMeta =
      const VerificationMeta('waterMonthlyEstimate');
  @override
  late final GeneratedColumn<double> waterMonthlyEstimate =
      GeneratedColumn<double>(
        'water_monthly_estimate',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  @override
  late final GeneratedColumnWithTypeConverter<BillingMethod?, String>
  electricityBillingMethod =
      GeneratedColumn<String>(
        'electricity_billing_method',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<BillingMethod?>(
        $ListingsTable.$converterelectricityBillingMethod,
      );
  static const VerificationMeta _electricityUnitPriceMeta =
      const VerificationMeta('electricityUnitPrice');
  @override
  late final GeneratedColumn<double> electricityUnitPrice =
      GeneratedColumn<double>(
        'electricity_unit_price',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _electricityMonthlyEstimateMeta =
      const VerificationMeta('electricityMonthlyEstimate');
  @override
  late final GeneratedColumn<double> electricityMonthlyEstimate =
      GeneratedColumn<double>(
        'electricity_monthly_estimate',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  @override
  late final GeneratedColumnWithTypeConverter<AgencyFeeType?, String>
  agencyFeeType = GeneratedColumn<String>(
    'agency_fee_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<AgencyFeeType?>($ListingsTable.$converteragencyFeeType);
  static const VerificationMeta _agencyFeeValueMeta = const VerificationMeta(
    'agencyFeeValue',
  );
  @override
  late final GeneratedColumn<double> agencyFeeValue = GeneratedColumn<double>(
    'agency_fee_value',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _minLeaseMonthsMeta = const VerificationMeta(
    'minLeaseMonths',
  );
  @override
  late final GeneratedColumn<int> minLeaseMonths = GeneratedColumn<int>(
    'min_lease_months',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _availableFromMeta = const VerificationMeta(
    'availableFrom',
  );
  @override
  late final GeneratedColumn<DateTime> availableFrom =
      GeneratedColumn<DateTime>(
        'available_from',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _daylightDayLevelMeta = const VerificationMeta(
    'daylightDayLevel',
  );
  @override
  late final GeneratedColumn<int> daylightDayLevel = GeneratedColumn<int>(
    'daylight_day_level',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _daylightDayLuxMeta = const VerificationMeta(
    'daylightDayLux',
  );
  @override
  late final GeneratedColumn<double> daylightDayLux = GeneratedColumn<double>(
    'daylight_day_lux',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _daylightDayNoteMeta = const VerificationMeta(
    'daylightDayNote',
  );
  @override
  late final GeneratedColumn<String> daylightDayNote = GeneratedColumn<String>(
    'daylight_day_note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _daylightNightLevelMeta =
      const VerificationMeta('daylightNightLevel');
  @override
  late final GeneratedColumn<int> daylightNightLevel = GeneratedColumn<int>(
    'daylight_night_level',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _daylightNightLuxMeta = const VerificationMeta(
    'daylightNightLux',
  );
  @override
  late final GeneratedColumn<double> daylightNightLux = GeneratedColumn<double>(
    'daylight_night_lux',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _daylightNightNoteMeta = const VerificationMeta(
    'daylightNightNote',
  );
  @override
  late final GeneratedColumn<String> daylightNightNote =
      GeneratedColumn<String>(
        'daylight_night_note',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _noiseDayLevelMeta = const VerificationMeta(
    'noiseDayLevel',
  );
  @override
  late final GeneratedColumn<int> noiseDayLevel = GeneratedColumn<int>(
    'noise_day_level',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noiseDayDbMeta = const VerificationMeta(
    'noiseDayDb',
  );
  @override
  late final GeneratedColumn<double> noiseDayDb = GeneratedColumn<double>(
    'noise_day_db',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noiseDayNoteMeta = const VerificationMeta(
    'noiseDayNote',
  );
  @override
  late final GeneratedColumn<String> noiseDayNote = GeneratedColumn<String>(
    'noise_day_note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noiseNightLevelMeta = const VerificationMeta(
    'noiseNightLevel',
  );
  @override
  late final GeneratedColumn<int> noiseNightLevel = GeneratedColumn<int>(
    'noise_night_level',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noiseNightDbMeta = const VerificationMeta(
    'noiseNightDb',
  );
  @override
  late final GeneratedColumn<double> noiseNightDb = GeneratedColumn<double>(
    'noise_night_db',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noiseNightNoteMeta = const VerificationMeta(
    'noiseNightNote',
  );
  @override
  late final GeneratedColumn<String> noiseNightNote = GeneratedColumn<String>(
    'noise_night_note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _hygieneLevelMeta = const VerificationMeta(
    'hygieneLevel',
  );
  @override
  late final GeneratedColumn<int> hygieneLevel = GeneratedColumn<int>(
    'hygiene_level',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _hygieneNoteMeta = const VerificationMeta(
    'hygieneNote',
  );
  @override
  late final GeneratedColumn<String> hygieneNote = GeneratedColumn<String>(
    'hygiene_note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _waterPressureLevelMeta =
      const VerificationMeta('waterPressureLevel');
  @override
  late final GeneratedColumn<int> waterPressureLevel = GeneratedColumn<int>(
    'water_pressure_level',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _waterPressureNoteMeta = const VerificationMeta(
    'waterPressureNote',
  );
  @override
  late final GeneratedColumn<String> waterPressureNote =
      GeneratedColumn<String>(
        'water_pressure_note',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _drainageLevelMeta = const VerificationMeta(
    'drainageLevel',
  );
  @override
  late final GeneratedColumn<int> drainageLevel = GeneratedColumn<int>(
    'drainage_level',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _drainageNoteMeta = const VerificationMeta(
    'drainageNote',
  );
  @override
  late final GeneratedColumn<String> drainageNote = GeneratedColumn<String>(
    'drainage_note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _landlordImpressionMeta =
      const VerificationMeta('landlordImpression');
  @override
  late final GeneratedColumn<String> landlordImpression =
      GeneratedColumn<String>(
        'landlord_impression',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _overallRatingMeta = const VerificationMeta(
    'overallRating',
  );
  @override
  late final GeneratedColumn<int> overallRating = GeneratedColumn<int>(
    'overall_rating',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    createdAt,
    updatedAt,
    address,
    longitude,
    latitude,
    nearestDoorDistanceMeters,
    fullAddressText,
    rentalType,
    landlordType,
    viewingStatus,
    viewingDate,
    landlordName,
    landlordPhone,
    landlordWechat,
    landlordContactNote,
    buildingArea,
    layoutRooms,
    layoutHalls,
    layoutBathrooms,
    floor,
    totalFloors,
    hasElevator,
    orientation,
    decorationLevel,
    balcony,
    kitchenType,
    bathroomCount,
    bathroomType,
    bathroomWetDrySeparated,
    monthlyRent,
    depositMonths,
    paymentCycleMonths,
    waterBillingMethod,
    waterUnitPrice,
    waterMonthlyEstimate,
    electricityBillingMethod,
    electricityUnitPrice,
    electricityMonthlyEstimate,
    agencyFeeType,
    agencyFeeValue,
    minLeaseMonths,
    availableFrom,
    daylightDayLevel,
    daylightDayLux,
    daylightDayNote,
    daylightNightLevel,
    daylightNightLux,
    daylightNightNote,
    noiseDayLevel,
    noiseDayDb,
    noiseDayNote,
    noiseNightLevel,
    noiseNightDb,
    noiseNightNote,
    hygieneLevel,
    hygieneNote,
    waterPressureLevel,
    waterPressureNote,
    drainageLevel,
    drainageNote,
    landlordImpression,
    overallRating,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'listings';
  @override
  VerificationContext validateIntegrity(
    Insertable<Listing> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    }
    if (data.containsKey('longitude')) {
      context.handle(
        _longitudeMeta,
        longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta),
      );
    }
    if (data.containsKey('latitude')) {
      context.handle(
        _latitudeMeta,
        latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta),
      );
    }
    if (data.containsKey('nearest_door_distance_meters')) {
      context.handle(
        _nearestDoorDistanceMetersMeta,
        nearestDoorDistanceMeters.isAcceptableOrUnknown(
          data['nearest_door_distance_meters']!,
          _nearestDoorDistanceMetersMeta,
        ),
      );
    }
    if (data.containsKey('full_address_text')) {
      context.handle(
        _fullAddressTextMeta,
        fullAddressText.isAcceptableOrUnknown(
          data['full_address_text']!,
          _fullAddressTextMeta,
        ),
      );
    }
    if (data.containsKey('viewing_date')) {
      context.handle(
        _viewingDateMeta,
        viewingDate.isAcceptableOrUnknown(
          data['viewing_date']!,
          _viewingDateMeta,
        ),
      );
    }
    if (data.containsKey('landlord_name')) {
      context.handle(
        _landlordNameMeta,
        landlordName.isAcceptableOrUnknown(
          data['landlord_name']!,
          _landlordNameMeta,
        ),
      );
    }
    if (data.containsKey('landlord_phone')) {
      context.handle(
        _landlordPhoneMeta,
        landlordPhone.isAcceptableOrUnknown(
          data['landlord_phone']!,
          _landlordPhoneMeta,
        ),
      );
    }
    if (data.containsKey('landlord_wechat')) {
      context.handle(
        _landlordWechatMeta,
        landlordWechat.isAcceptableOrUnknown(
          data['landlord_wechat']!,
          _landlordWechatMeta,
        ),
      );
    }
    if (data.containsKey('landlord_contact_note')) {
      context.handle(
        _landlordContactNoteMeta,
        landlordContactNote.isAcceptableOrUnknown(
          data['landlord_contact_note']!,
          _landlordContactNoteMeta,
        ),
      );
    }
    if (data.containsKey('building_area')) {
      context.handle(
        _buildingAreaMeta,
        buildingArea.isAcceptableOrUnknown(
          data['building_area']!,
          _buildingAreaMeta,
        ),
      );
    }
    if (data.containsKey('layout_rooms')) {
      context.handle(
        _layoutRoomsMeta,
        layoutRooms.isAcceptableOrUnknown(
          data['layout_rooms']!,
          _layoutRoomsMeta,
        ),
      );
    }
    if (data.containsKey('layout_halls')) {
      context.handle(
        _layoutHallsMeta,
        layoutHalls.isAcceptableOrUnknown(
          data['layout_halls']!,
          _layoutHallsMeta,
        ),
      );
    }
    if (data.containsKey('layout_bathrooms')) {
      context.handle(
        _layoutBathroomsMeta,
        layoutBathrooms.isAcceptableOrUnknown(
          data['layout_bathrooms']!,
          _layoutBathroomsMeta,
        ),
      );
    }
    if (data.containsKey('floor')) {
      context.handle(
        _floorMeta,
        floor.isAcceptableOrUnknown(data['floor']!, _floorMeta),
      );
    }
    if (data.containsKey('total_floors')) {
      context.handle(
        _totalFloorsMeta,
        totalFloors.isAcceptableOrUnknown(
          data['total_floors']!,
          _totalFloorsMeta,
        ),
      );
    }
    if (data.containsKey('has_elevator')) {
      context.handle(
        _hasElevatorMeta,
        hasElevator.isAcceptableOrUnknown(
          data['has_elevator']!,
          _hasElevatorMeta,
        ),
      );
    }
    if (data.containsKey('bathroom_count')) {
      context.handle(
        _bathroomCountMeta,
        bathroomCount.isAcceptableOrUnknown(
          data['bathroom_count']!,
          _bathroomCountMeta,
        ),
      );
    }
    if (data.containsKey('bathroom_wet_dry_separated')) {
      context.handle(
        _bathroomWetDrySeparatedMeta,
        bathroomWetDrySeparated.isAcceptableOrUnknown(
          data['bathroom_wet_dry_separated']!,
          _bathroomWetDrySeparatedMeta,
        ),
      );
    }
    if (data.containsKey('monthly_rent')) {
      context.handle(
        _monthlyRentMeta,
        monthlyRent.isAcceptableOrUnknown(
          data['monthly_rent']!,
          _monthlyRentMeta,
        ),
      );
    }
    if (data.containsKey('deposit_months')) {
      context.handle(
        _depositMonthsMeta,
        depositMonths.isAcceptableOrUnknown(
          data['deposit_months']!,
          _depositMonthsMeta,
        ),
      );
    }
    if (data.containsKey('payment_cycle_months')) {
      context.handle(
        _paymentCycleMonthsMeta,
        paymentCycleMonths.isAcceptableOrUnknown(
          data['payment_cycle_months']!,
          _paymentCycleMonthsMeta,
        ),
      );
    }
    if (data.containsKey('water_unit_price')) {
      context.handle(
        _waterUnitPriceMeta,
        waterUnitPrice.isAcceptableOrUnknown(
          data['water_unit_price']!,
          _waterUnitPriceMeta,
        ),
      );
    }
    if (data.containsKey('water_monthly_estimate')) {
      context.handle(
        _waterMonthlyEstimateMeta,
        waterMonthlyEstimate.isAcceptableOrUnknown(
          data['water_monthly_estimate']!,
          _waterMonthlyEstimateMeta,
        ),
      );
    }
    if (data.containsKey('electricity_unit_price')) {
      context.handle(
        _electricityUnitPriceMeta,
        electricityUnitPrice.isAcceptableOrUnknown(
          data['electricity_unit_price']!,
          _electricityUnitPriceMeta,
        ),
      );
    }
    if (data.containsKey('electricity_monthly_estimate')) {
      context.handle(
        _electricityMonthlyEstimateMeta,
        electricityMonthlyEstimate.isAcceptableOrUnknown(
          data['electricity_monthly_estimate']!,
          _electricityMonthlyEstimateMeta,
        ),
      );
    }
    if (data.containsKey('agency_fee_value')) {
      context.handle(
        _agencyFeeValueMeta,
        agencyFeeValue.isAcceptableOrUnknown(
          data['agency_fee_value']!,
          _agencyFeeValueMeta,
        ),
      );
    }
    if (data.containsKey('min_lease_months')) {
      context.handle(
        _minLeaseMonthsMeta,
        minLeaseMonths.isAcceptableOrUnknown(
          data['min_lease_months']!,
          _minLeaseMonthsMeta,
        ),
      );
    }
    if (data.containsKey('available_from')) {
      context.handle(
        _availableFromMeta,
        availableFrom.isAcceptableOrUnknown(
          data['available_from']!,
          _availableFromMeta,
        ),
      );
    }
    if (data.containsKey('daylight_day_level')) {
      context.handle(
        _daylightDayLevelMeta,
        daylightDayLevel.isAcceptableOrUnknown(
          data['daylight_day_level']!,
          _daylightDayLevelMeta,
        ),
      );
    }
    if (data.containsKey('daylight_day_lux')) {
      context.handle(
        _daylightDayLuxMeta,
        daylightDayLux.isAcceptableOrUnknown(
          data['daylight_day_lux']!,
          _daylightDayLuxMeta,
        ),
      );
    }
    if (data.containsKey('daylight_day_note')) {
      context.handle(
        _daylightDayNoteMeta,
        daylightDayNote.isAcceptableOrUnknown(
          data['daylight_day_note']!,
          _daylightDayNoteMeta,
        ),
      );
    }
    if (data.containsKey('daylight_night_level')) {
      context.handle(
        _daylightNightLevelMeta,
        daylightNightLevel.isAcceptableOrUnknown(
          data['daylight_night_level']!,
          _daylightNightLevelMeta,
        ),
      );
    }
    if (data.containsKey('daylight_night_lux')) {
      context.handle(
        _daylightNightLuxMeta,
        daylightNightLux.isAcceptableOrUnknown(
          data['daylight_night_lux']!,
          _daylightNightLuxMeta,
        ),
      );
    }
    if (data.containsKey('daylight_night_note')) {
      context.handle(
        _daylightNightNoteMeta,
        daylightNightNote.isAcceptableOrUnknown(
          data['daylight_night_note']!,
          _daylightNightNoteMeta,
        ),
      );
    }
    if (data.containsKey('noise_day_level')) {
      context.handle(
        _noiseDayLevelMeta,
        noiseDayLevel.isAcceptableOrUnknown(
          data['noise_day_level']!,
          _noiseDayLevelMeta,
        ),
      );
    }
    if (data.containsKey('noise_day_db')) {
      context.handle(
        _noiseDayDbMeta,
        noiseDayDb.isAcceptableOrUnknown(
          data['noise_day_db']!,
          _noiseDayDbMeta,
        ),
      );
    }
    if (data.containsKey('noise_day_note')) {
      context.handle(
        _noiseDayNoteMeta,
        noiseDayNote.isAcceptableOrUnknown(
          data['noise_day_note']!,
          _noiseDayNoteMeta,
        ),
      );
    }
    if (data.containsKey('noise_night_level')) {
      context.handle(
        _noiseNightLevelMeta,
        noiseNightLevel.isAcceptableOrUnknown(
          data['noise_night_level']!,
          _noiseNightLevelMeta,
        ),
      );
    }
    if (data.containsKey('noise_night_db')) {
      context.handle(
        _noiseNightDbMeta,
        noiseNightDb.isAcceptableOrUnknown(
          data['noise_night_db']!,
          _noiseNightDbMeta,
        ),
      );
    }
    if (data.containsKey('noise_night_note')) {
      context.handle(
        _noiseNightNoteMeta,
        noiseNightNote.isAcceptableOrUnknown(
          data['noise_night_note']!,
          _noiseNightNoteMeta,
        ),
      );
    }
    if (data.containsKey('hygiene_level')) {
      context.handle(
        _hygieneLevelMeta,
        hygieneLevel.isAcceptableOrUnknown(
          data['hygiene_level']!,
          _hygieneLevelMeta,
        ),
      );
    }
    if (data.containsKey('hygiene_note')) {
      context.handle(
        _hygieneNoteMeta,
        hygieneNote.isAcceptableOrUnknown(
          data['hygiene_note']!,
          _hygieneNoteMeta,
        ),
      );
    }
    if (data.containsKey('water_pressure_level')) {
      context.handle(
        _waterPressureLevelMeta,
        waterPressureLevel.isAcceptableOrUnknown(
          data['water_pressure_level']!,
          _waterPressureLevelMeta,
        ),
      );
    }
    if (data.containsKey('water_pressure_note')) {
      context.handle(
        _waterPressureNoteMeta,
        waterPressureNote.isAcceptableOrUnknown(
          data['water_pressure_note']!,
          _waterPressureNoteMeta,
        ),
      );
    }
    if (data.containsKey('drainage_level')) {
      context.handle(
        _drainageLevelMeta,
        drainageLevel.isAcceptableOrUnknown(
          data['drainage_level']!,
          _drainageLevelMeta,
        ),
      );
    }
    if (data.containsKey('drainage_note')) {
      context.handle(
        _drainageNoteMeta,
        drainageNote.isAcceptableOrUnknown(
          data['drainage_note']!,
          _drainageNoteMeta,
        ),
      );
    }
    if (data.containsKey('landlord_impression')) {
      context.handle(
        _landlordImpressionMeta,
        landlordImpression.isAcceptableOrUnknown(
          data['landlord_impression']!,
          _landlordImpressionMeta,
        ),
      );
    }
    if (data.containsKey('overall_rating')) {
      context.handle(
        _overallRatingMeta,
        overallRating.isAcceptableOrUnknown(
          data['overall_rating']!,
          _overallRatingMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Listing map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Listing(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      ),
      longitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}longitude'],
      ),
      latitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}latitude'],
      ),
      nearestDoorDistanceMeters: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}nearest_door_distance_meters'],
      ),
      fullAddressText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}full_address_text'],
      ),
      rentalType: $ListingsTable.$converterrentalType.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}rental_type'],
        ),
      ),
      landlordType: $ListingsTable.$converterlandlordType.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}landlord_type'],
        ),
      ),
      viewingStatus: $ListingsTable.$converterviewingStatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}viewing_status'],
        )!,
      ),
      viewingDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}viewing_date'],
      ),
      landlordName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}landlord_name'],
      ),
      landlordPhone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}landlord_phone'],
      ),
      landlordWechat: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}landlord_wechat'],
      ),
      landlordContactNote: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}landlord_contact_note'],
      ),
      buildingArea: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}building_area'],
      ),
      layoutRooms: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}layout_rooms'],
      ),
      layoutHalls: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}layout_halls'],
      ),
      layoutBathrooms: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}layout_bathrooms'],
      ),
      floor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}floor'],
      ),
      totalFloors: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_floors'],
      ),
      hasElevator: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}has_elevator'],
      ),
      orientation: $ListingsTable.$converterorientation.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}orientation'],
        ),
      ),
      decorationLevel: $ListingsTable.$converterdecorationLevel.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}decoration_level'],
        ),
      ),
      balcony: $ListingsTable.$converterbalcony.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}balcony'],
        ),
      ),
      kitchenType: $ListingsTable.$converterkitchenType.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}kitchen_type'],
        ),
      ),
      bathroomCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}bathroom_count'],
      ),
      bathroomType: $ListingsTable.$converterbathroomType.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}bathroom_type'],
        ),
      ),
      bathroomWetDrySeparated: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}bathroom_wet_dry_separated'],
      ),
      monthlyRent: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}monthly_rent'],
      ),
      depositMonths: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deposit_months'],
      ),
      paymentCycleMonths: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}payment_cycle_months'],
      ),
      waterBillingMethod: $ListingsTable.$converterwaterBillingMethod.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}water_billing_method'],
        ),
      ),
      waterUnitPrice: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}water_unit_price'],
      ),
      waterMonthlyEstimate: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}water_monthly_estimate'],
      ),
      electricityBillingMethod: $ListingsTable
          .$converterelectricityBillingMethod
          .fromSql(
            attachedDatabase.typeMapping.read(
              DriftSqlType.string,
              data['${effectivePrefix}electricity_billing_method'],
            ),
          ),
      electricityUnitPrice: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}electricity_unit_price'],
      ),
      electricityMonthlyEstimate: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}electricity_monthly_estimate'],
      ),
      agencyFeeType: $ListingsTable.$converteragencyFeeType.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}agency_fee_type'],
        ),
      ),
      agencyFeeValue: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}agency_fee_value'],
      ),
      minLeaseMonths: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}min_lease_months'],
      ),
      availableFrom: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}available_from'],
      ),
      daylightDayLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}daylight_day_level'],
      ),
      daylightDayLux: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}daylight_day_lux'],
      ),
      daylightDayNote: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}daylight_day_note'],
      ),
      daylightNightLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}daylight_night_level'],
      ),
      daylightNightLux: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}daylight_night_lux'],
      ),
      daylightNightNote: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}daylight_night_note'],
      ),
      noiseDayLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}noise_day_level'],
      ),
      noiseDayDb: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}noise_day_db'],
      ),
      noiseDayNote: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}noise_day_note'],
      ),
      noiseNightLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}noise_night_level'],
      ),
      noiseNightDb: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}noise_night_db'],
      ),
      noiseNightNote: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}noise_night_note'],
      ),
      hygieneLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hygiene_level'],
      ),
      hygieneNote: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hygiene_note'],
      ),
      waterPressureLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}water_pressure_level'],
      ),
      waterPressureNote: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}water_pressure_note'],
      ),
      drainageLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}drainage_level'],
      ),
      drainageNote: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}drainage_note'],
      ),
      landlordImpression: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}landlord_impression'],
      ),
      overallRating: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}overall_rating'],
      ),
    );
  }

  @override
  $ListingsTable createAlias(String alias) {
    return $ListingsTable(attachedDatabase, alias);
  }

  static TypeConverter<RentalType?, String?> $converterrentalType =
      rentalTypeConverter;
  static TypeConverter<LandlordType?, String?> $converterlandlordType =
      landlordTypeConverter;
  static TypeConverter<ViewingStatus, String> $converterviewingStatus =
      const ViewingStatusConverter();
  static TypeConverter<Orientation?, String?> $converterorientation =
      orientationConverter;
  static TypeConverter<DecorationLevel?, String?> $converterdecorationLevel =
      decorationLevelConverter;
  static TypeConverter<Balcony?, String?> $converterbalcony = balconyConverter;
  static TypeConverter<KitchenType?, String?> $converterkitchenType =
      kitchenTypeConverter;
  static TypeConverter<BathroomType?, String?> $converterbathroomType =
      bathroomTypeConverter;
  static TypeConverter<BillingMethod?, String?> $converterwaterBillingMethod =
      billingMethodConverter;
  static TypeConverter<BillingMethod?, String?>
  $converterelectricityBillingMethod = billingMethodConverter;
  static TypeConverter<AgencyFeeType?, String?> $converteragencyFeeType =
      agencyFeeTypeConverter;
}

class Listing extends DataClass implements Insertable<Listing> {
  final int id;
  final String name;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? address;
  final double? longitude;
  final double? latitude;
  final int? nearestDoorDistanceMeters;
  final String? fullAddressText;
  final RentalType? rentalType;
  final LandlordType? landlordType;
  final ViewingStatus viewingStatus;
  final DateTime? viewingDate;
  final String? landlordName;
  final String? landlordPhone;
  final String? landlordWechat;
  final String? landlordContactNote;
  final double? buildingArea;
  final int? layoutRooms;
  final int? layoutHalls;
  final int? layoutBathrooms;
  final int? floor;
  final int? totalFloors;
  final bool? hasElevator;
  final Orientation? orientation;
  final DecorationLevel? decorationLevel;
  final Balcony? balcony;
  final KitchenType? kitchenType;
  final int? bathroomCount;
  final BathroomType? bathroomType;
  final bool? bathroomWetDrySeparated;
  final double? monthlyRent;
  final int? depositMonths;
  final int? paymentCycleMonths;
  final BillingMethod? waterBillingMethod;
  final double? waterUnitPrice;
  final double? waterMonthlyEstimate;
  final BillingMethod? electricityBillingMethod;
  final double? electricityUnitPrice;
  final double? electricityMonthlyEstimate;
  final AgencyFeeType? agencyFeeType;
  final double? agencyFeeValue;
  final int? minLeaseMonths;
  final DateTime? availableFrom;
  final int? daylightDayLevel;
  final double? daylightDayLux;
  final String? daylightDayNote;
  final int? daylightNightLevel;
  final double? daylightNightLux;
  final String? daylightNightNote;
  final int? noiseDayLevel;
  final double? noiseDayDb;
  final String? noiseDayNote;
  final int? noiseNightLevel;
  final double? noiseNightDb;
  final String? noiseNightNote;
  final int? hygieneLevel;
  final String? hygieneNote;
  final int? waterPressureLevel;
  final String? waterPressureNote;
  final int? drainageLevel;
  final String? drainageNote;
  final String? landlordImpression;
  final int? overallRating;
  const Listing({
    required this.id,
    required this.name,
    required this.createdAt,
    required this.updatedAt,
    this.address,
    this.longitude,
    this.latitude,
    this.nearestDoorDistanceMeters,
    this.fullAddressText,
    this.rentalType,
    this.landlordType,
    required this.viewingStatus,
    this.viewingDate,
    this.landlordName,
    this.landlordPhone,
    this.landlordWechat,
    this.landlordContactNote,
    this.buildingArea,
    this.layoutRooms,
    this.layoutHalls,
    this.layoutBathrooms,
    this.floor,
    this.totalFloors,
    this.hasElevator,
    this.orientation,
    this.decorationLevel,
    this.balcony,
    this.kitchenType,
    this.bathroomCount,
    this.bathroomType,
    this.bathroomWetDrySeparated,
    this.monthlyRent,
    this.depositMonths,
    this.paymentCycleMonths,
    this.waterBillingMethod,
    this.waterUnitPrice,
    this.waterMonthlyEstimate,
    this.electricityBillingMethod,
    this.electricityUnitPrice,
    this.electricityMonthlyEstimate,
    this.agencyFeeType,
    this.agencyFeeValue,
    this.minLeaseMonths,
    this.availableFrom,
    this.daylightDayLevel,
    this.daylightDayLux,
    this.daylightDayNote,
    this.daylightNightLevel,
    this.daylightNightLux,
    this.daylightNightNote,
    this.noiseDayLevel,
    this.noiseDayDb,
    this.noiseDayNote,
    this.noiseNightLevel,
    this.noiseNightDb,
    this.noiseNightNote,
    this.hygieneLevel,
    this.hygieneNote,
    this.waterPressureLevel,
    this.waterPressureNote,
    this.drainageLevel,
    this.drainageNote,
    this.landlordImpression,
    this.overallRating,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || address != null) {
      map['address'] = Variable<String>(address);
    }
    if (!nullToAbsent || longitude != null) {
      map['longitude'] = Variable<double>(longitude);
    }
    if (!nullToAbsent || latitude != null) {
      map['latitude'] = Variable<double>(latitude);
    }
    if (!nullToAbsent || nearestDoorDistanceMeters != null) {
      map['nearest_door_distance_meters'] = Variable<int>(
        nearestDoorDistanceMeters,
      );
    }
    if (!nullToAbsent || fullAddressText != null) {
      map['full_address_text'] = Variable<String>(fullAddressText);
    }
    if (!nullToAbsent || rentalType != null) {
      map['rental_type'] = Variable<String>(
        $ListingsTable.$converterrentalType.toSql(rentalType),
      );
    }
    if (!nullToAbsent || landlordType != null) {
      map['landlord_type'] = Variable<String>(
        $ListingsTable.$converterlandlordType.toSql(landlordType),
      );
    }
    {
      map['viewing_status'] = Variable<String>(
        $ListingsTable.$converterviewingStatus.toSql(viewingStatus),
      );
    }
    if (!nullToAbsent || viewingDate != null) {
      map['viewing_date'] = Variable<DateTime>(viewingDate);
    }
    if (!nullToAbsent || landlordName != null) {
      map['landlord_name'] = Variable<String>(landlordName);
    }
    if (!nullToAbsent || landlordPhone != null) {
      map['landlord_phone'] = Variable<String>(landlordPhone);
    }
    if (!nullToAbsent || landlordWechat != null) {
      map['landlord_wechat'] = Variable<String>(landlordWechat);
    }
    if (!nullToAbsent || landlordContactNote != null) {
      map['landlord_contact_note'] = Variable<String>(landlordContactNote);
    }
    if (!nullToAbsent || buildingArea != null) {
      map['building_area'] = Variable<double>(buildingArea);
    }
    if (!nullToAbsent || layoutRooms != null) {
      map['layout_rooms'] = Variable<int>(layoutRooms);
    }
    if (!nullToAbsent || layoutHalls != null) {
      map['layout_halls'] = Variable<int>(layoutHalls);
    }
    if (!nullToAbsent || layoutBathrooms != null) {
      map['layout_bathrooms'] = Variable<int>(layoutBathrooms);
    }
    if (!nullToAbsent || floor != null) {
      map['floor'] = Variable<int>(floor);
    }
    if (!nullToAbsent || totalFloors != null) {
      map['total_floors'] = Variable<int>(totalFloors);
    }
    if (!nullToAbsent || hasElevator != null) {
      map['has_elevator'] = Variable<bool>(hasElevator);
    }
    if (!nullToAbsent || orientation != null) {
      map['orientation'] = Variable<String>(
        $ListingsTable.$converterorientation.toSql(orientation),
      );
    }
    if (!nullToAbsent || decorationLevel != null) {
      map['decoration_level'] = Variable<String>(
        $ListingsTable.$converterdecorationLevel.toSql(decorationLevel),
      );
    }
    if (!nullToAbsent || balcony != null) {
      map['balcony'] = Variable<String>(
        $ListingsTable.$converterbalcony.toSql(balcony),
      );
    }
    if (!nullToAbsent || kitchenType != null) {
      map['kitchen_type'] = Variable<String>(
        $ListingsTable.$converterkitchenType.toSql(kitchenType),
      );
    }
    if (!nullToAbsent || bathroomCount != null) {
      map['bathroom_count'] = Variable<int>(bathroomCount);
    }
    if (!nullToAbsent || bathroomType != null) {
      map['bathroom_type'] = Variable<String>(
        $ListingsTable.$converterbathroomType.toSql(bathroomType),
      );
    }
    if (!nullToAbsent || bathroomWetDrySeparated != null) {
      map['bathroom_wet_dry_separated'] = Variable<bool>(
        bathroomWetDrySeparated,
      );
    }
    if (!nullToAbsent || monthlyRent != null) {
      map['monthly_rent'] = Variable<double>(monthlyRent);
    }
    if (!nullToAbsent || depositMonths != null) {
      map['deposit_months'] = Variable<int>(depositMonths);
    }
    if (!nullToAbsent || paymentCycleMonths != null) {
      map['payment_cycle_months'] = Variable<int>(paymentCycleMonths);
    }
    if (!nullToAbsent || waterBillingMethod != null) {
      map['water_billing_method'] = Variable<String>(
        $ListingsTable.$converterwaterBillingMethod.toSql(waterBillingMethod),
      );
    }
    if (!nullToAbsent || waterUnitPrice != null) {
      map['water_unit_price'] = Variable<double>(waterUnitPrice);
    }
    if (!nullToAbsent || waterMonthlyEstimate != null) {
      map['water_monthly_estimate'] = Variable<double>(waterMonthlyEstimate);
    }
    if (!nullToAbsent || electricityBillingMethod != null) {
      map['electricity_billing_method'] = Variable<String>(
        $ListingsTable.$converterelectricityBillingMethod.toSql(
          electricityBillingMethod,
        ),
      );
    }
    if (!nullToAbsent || electricityUnitPrice != null) {
      map['electricity_unit_price'] = Variable<double>(electricityUnitPrice);
    }
    if (!nullToAbsent || electricityMonthlyEstimate != null) {
      map['electricity_monthly_estimate'] = Variable<double>(
        electricityMonthlyEstimate,
      );
    }
    if (!nullToAbsent || agencyFeeType != null) {
      map['agency_fee_type'] = Variable<String>(
        $ListingsTable.$converteragencyFeeType.toSql(agencyFeeType),
      );
    }
    if (!nullToAbsent || agencyFeeValue != null) {
      map['agency_fee_value'] = Variable<double>(agencyFeeValue);
    }
    if (!nullToAbsent || minLeaseMonths != null) {
      map['min_lease_months'] = Variable<int>(minLeaseMonths);
    }
    if (!nullToAbsent || availableFrom != null) {
      map['available_from'] = Variable<DateTime>(availableFrom);
    }
    if (!nullToAbsent || daylightDayLevel != null) {
      map['daylight_day_level'] = Variable<int>(daylightDayLevel);
    }
    if (!nullToAbsent || daylightDayLux != null) {
      map['daylight_day_lux'] = Variable<double>(daylightDayLux);
    }
    if (!nullToAbsent || daylightDayNote != null) {
      map['daylight_day_note'] = Variable<String>(daylightDayNote);
    }
    if (!nullToAbsent || daylightNightLevel != null) {
      map['daylight_night_level'] = Variable<int>(daylightNightLevel);
    }
    if (!nullToAbsent || daylightNightLux != null) {
      map['daylight_night_lux'] = Variable<double>(daylightNightLux);
    }
    if (!nullToAbsent || daylightNightNote != null) {
      map['daylight_night_note'] = Variable<String>(daylightNightNote);
    }
    if (!nullToAbsent || noiseDayLevel != null) {
      map['noise_day_level'] = Variable<int>(noiseDayLevel);
    }
    if (!nullToAbsent || noiseDayDb != null) {
      map['noise_day_db'] = Variable<double>(noiseDayDb);
    }
    if (!nullToAbsent || noiseDayNote != null) {
      map['noise_day_note'] = Variable<String>(noiseDayNote);
    }
    if (!nullToAbsent || noiseNightLevel != null) {
      map['noise_night_level'] = Variable<int>(noiseNightLevel);
    }
    if (!nullToAbsent || noiseNightDb != null) {
      map['noise_night_db'] = Variable<double>(noiseNightDb);
    }
    if (!nullToAbsent || noiseNightNote != null) {
      map['noise_night_note'] = Variable<String>(noiseNightNote);
    }
    if (!nullToAbsent || hygieneLevel != null) {
      map['hygiene_level'] = Variable<int>(hygieneLevel);
    }
    if (!nullToAbsent || hygieneNote != null) {
      map['hygiene_note'] = Variable<String>(hygieneNote);
    }
    if (!nullToAbsent || waterPressureLevel != null) {
      map['water_pressure_level'] = Variable<int>(waterPressureLevel);
    }
    if (!nullToAbsent || waterPressureNote != null) {
      map['water_pressure_note'] = Variable<String>(waterPressureNote);
    }
    if (!nullToAbsent || drainageLevel != null) {
      map['drainage_level'] = Variable<int>(drainageLevel);
    }
    if (!nullToAbsent || drainageNote != null) {
      map['drainage_note'] = Variable<String>(drainageNote);
    }
    if (!nullToAbsent || landlordImpression != null) {
      map['landlord_impression'] = Variable<String>(landlordImpression);
    }
    if (!nullToAbsent || overallRating != null) {
      map['overall_rating'] = Variable<int>(overallRating);
    }
    return map;
  }

  ListingsCompanion toCompanion(bool nullToAbsent) {
    return ListingsCompanion(
      id: Value(id),
      name: Value(name),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      address: address == null && nullToAbsent
          ? const Value.absent()
          : Value(address),
      longitude: longitude == null && nullToAbsent
          ? const Value.absent()
          : Value(longitude),
      latitude: latitude == null && nullToAbsent
          ? const Value.absent()
          : Value(latitude),
      nearestDoorDistanceMeters:
          nearestDoorDistanceMeters == null && nullToAbsent
          ? const Value.absent()
          : Value(nearestDoorDistanceMeters),
      fullAddressText: fullAddressText == null && nullToAbsent
          ? const Value.absent()
          : Value(fullAddressText),
      rentalType: rentalType == null && nullToAbsent
          ? const Value.absent()
          : Value(rentalType),
      landlordType: landlordType == null && nullToAbsent
          ? const Value.absent()
          : Value(landlordType),
      viewingStatus: Value(viewingStatus),
      viewingDate: viewingDate == null && nullToAbsent
          ? const Value.absent()
          : Value(viewingDate),
      landlordName: landlordName == null && nullToAbsent
          ? const Value.absent()
          : Value(landlordName),
      landlordPhone: landlordPhone == null && nullToAbsent
          ? const Value.absent()
          : Value(landlordPhone),
      landlordWechat: landlordWechat == null && nullToAbsent
          ? const Value.absent()
          : Value(landlordWechat),
      landlordContactNote: landlordContactNote == null && nullToAbsent
          ? const Value.absent()
          : Value(landlordContactNote),
      buildingArea: buildingArea == null && nullToAbsent
          ? const Value.absent()
          : Value(buildingArea),
      layoutRooms: layoutRooms == null && nullToAbsent
          ? const Value.absent()
          : Value(layoutRooms),
      layoutHalls: layoutHalls == null && nullToAbsent
          ? const Value.absent()
          : Value(layoutHalls),
      layoutBathrooms: layoutBathrooms == null && nullToAbsent
          ? const Value.absent()
          : Value(layoutBathrooms),
      floor: floor == null && nullToAbsent
          ? const Value.absent()
          : Value(floor),
      totalFloors: totalFloors == null && nullToAbsent
          ? const Value.absent()
          : Value(totalFloors),
      hasElevator: hasElevator == null && nullToAbsent
          ? const Value.absent()
          : Value(hasElevator),
      orientation: orientation == null && nullToAbsent
          ? const Value.absent()
          : Value(orientation),
      decorationLevel: decorationLevel == null && nullToAbsent
          ? const Value.absent()
          : Value(decorationLevel),
      balcony: balcony == null && nullToAbsent
          ? const Value.absent()
          : Value(balcony),
      kitchenType: kitchenType == null && nullToAbsent
          ? const Value.absent()
          : Value(kitchenType),
      bathroomCount: bathroomCount == null && nullToAbsent
          ? const Value.absent()
          : Value(bathroomCount),
      bathroomType: bathroomType == null && nullToAbsent
          ? const Value.absent()
          : Value(bathroomType),
      bathroomWetDrySeparated: bathroomWetDrySeparated == null && nullToAbsent
          ? const Value.absent()
          : Value(bathroomWetDrySeparated),
      monthlyRent: monthlyRent == null && nullToAbsent
          ? const Value.absent()
          : Value(monthlyRent),
      depositMonths: depositMonths == null && nullToAbsent
          ? const Value.absent()
          : Value(depositMonths),
      paymentCycleMonths: paymentCycleMonths == null && nullToAbsent
          ? const Value.absent()
          : Value(paymentCycleMonths),
      waterBillingMethod: waterBillingMethod == null && nullToAbsent
          ? const Value.absent()
          : Value(waterBillingMethod),
      waterUnitPrice: waterUnitPrice == null && nullToAbsent
          ? const Value.absent()
          : Value(waterUnitPrice),
      waterMonthlyEstimate: waterMonthlyEstimate == null && nullToAbsent
          ? const Value.absent()
          : Value(waterMonthlyEstimate),
      electricityBillingMethod: electricityBillingMethod == null && nullToAbsent
          ? const Value.absent()
          : Value(electricityBillingMethod),
      electricityUnitPrice: electricityUnitPrice == null && nullToAbsent
          ? const Value.absent()
          : Value(electricityUnitPrice),
      electricityMonthlyEstimate:
          electricityMonthlyEstimate == null && nullToAbsent
          ? const Value.absent()
          : Value(electricityMonthlyEstimate),
      agencyFeeType: agencyFeeType == null && nullToAbsent
          ? const Value.absent()
          : Value(agencyFeeType),
      agencyFeeValue: agencyFeeValue == null && nullToAbsent
          ? const Value.absent()
          : Value(agencyFeeValue),
      minLeaseMonths: minLeaseMonths == null && nullToAbsent
          ? const Value.absent()
          : Value(minLeaseMonths),
      availableFrom: availableFrom == null && nullToAbsent
          ? const Value.absent()
          : Value(availableFrom),
      daylightDayLevel: daylightDayLevel == null && nullToAbsent
          ? const Value.absent()
          : Value(daylightDayLevel),
      daylightDayLux: daylightDayLux == null && nullToAbsent
          ? const Value.absent()
          : Value(daylightDayLux),
      daylightDayNote: daylightDayNote == null && nullToAbsent
          ? const Value.absent()
          : Value(daylightDayNote),
      daylightNightLevel: daylightNightLevel == null && nullToAbsent
          ? const Value.absent()
          : Value(daylightNightLevel),
      daylightNightLux: daylightNightLux == null && nullToAbsent
          ? const Value.absent()
          : Value(daylightNightLux),
      daylightNightNote: daylightNightNote == null && nullToAbsent
          ? const Value.absent()
          : Value(daylightNightNote),
      noiseDayLevel: noiseDayLevel == null && nullToAbsent
          ? const Value.absent()
          : Value(noiseDayLevel),
      noiseDayDb: noiseDayDb == null && nullToAbsent
          ? const Value.absent()
          : Value(noiseDayDb),
      noiseDayNote: noiseDayNote == null && nullToAbsent
          ? const Value.absent()
          : Value(noiseDayNote),
      noiseNightLevel: noiseNightLevel == null && nullToAbsent
          ? const Value.absent()
          : Value(noiseNightLevel),
      noiseNightDb: noiseNightDb == null && nullToAbsent
          ? const Value.absent()
          : Value(noiseNightDb),
      noiseNightNote: noiseNightNote == null && nullToAbsent
          ? const Value.absent()
          : Value(noiseNightNote),
      hygieneLevel: hygieneLevel == null && nullToAbsent
          ? const Value.absent()
          : Value(hygieneLevel),
      hygieneNote: hygieneNote == null && nullToAbsent
          ? const Value.absent()
          : Value(hygieneNote),
      waterPressureLevel: waterPressureLevel == null && nullToAbsent
          ? const Value.absent()
          : Value(waterPressureLevel),
      waterPressureNote: waterPressureNote == null && nullToAbsent
          ? const Value.absent()
          : Value(waterPressureNote),
      drainageLevel: drainageLevel == null && nullToAbsent
          ? const Value.absent()
          : Value(drainageLevel),
      drainageNote: drainageNote == null && nullToAbsent
          ? const Value.absent()
          : Value(drainageNote),
      landlordImpression: landlordImpression == null && nullToAbsent
          ? const Value.absent()
          : Value(landlordImpression),
      overallRating: overallRating == null && nullToAbsent
          ? const Value.absent()
          : Value(overallRating),
    );
  }

  factory Listing.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Listing(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      address: serializer.fromJson<String?>(json['address']),
      longitude: serializer.fromJson<double?>(json['longitude']),
      latitude: serializer.fromJson<double?>(json['latitude']),
      nearestDoorDistanceMeters: serializer.fromJson<int?>(
        json['nearestDoorDistanceMeters'],
      ),
      fullAddressText: serializer.fromJson<String?>(json['fullAddressText']),
      rentalType: serializer.fromJson<RentalType?>(json['rentalType']),
      landlordType: serializer.fromJson<LandlordType?>(json['landlordType']),
      viewingStatus: serializer.fromJson<ViewingStatus>(json['viewingStatus']),
      viewingDate: serializer.fromJson<DateTime?>(json['viewingDate']),
      landlordName: serializer.fromJson<String?>(json['landlordName']),
      landlordPhone: serializer.fromJson<String?>(json['landlordPhone']),
      landlordWechat: serializer.fromJson<String?>(json['landlordWechat']),
      landlordContactNote: serializer.fromJson<String?>(
        json['landlordContactNote'],
      ),
      buildingArea: serializer.fromJson<double?>(json['buildingArea']),
      layoutRooms: serializer.fromJson<int?>(json['layoutRooms']),
      layoutHalls: serializer.fromJson<int?>(json['layoutHalls']),
      layoutBathrooms: serializer.fromJson<int?>(json['layoutBathrooms']),
      floor: serializer.fromJson<int?>(json['floor']),
      totalFloors: serializer.fromJson<int?>(json['totalFloors']),
      hasElevator: serializer.fromJson<bool?>(json['hasElevator']),
      orientation: serializer.fromJson<Orientation?>(json['orientation']),
      decorationLevel: serializer.fromJson<DecorationLevel?>(
        json['decorationLevel'],
      ),
      balcony: serializer.fromJson<Balcony?>(json['balcony']),
      kitchenType: serializer.fromJson<KitchenType?>(json['kitchenType']),
      bathroomCount: serializer.fromJson<int?>(json['bathroomCount']),
      bathroomType: serializer.fromJson<BathroomType?>(json['bathroomType']),
      bathroomWetDrySeparated: serializer.fromJson<bool?>(
        json['bathroomWetDrySeparated'],
      ),
      monthlyRent: serializer.fromJson<double?>(json['monthlyRent']),
      depositMonths: serializer.fromJson<int?>(json['depositMonths']),
      paymentCycleMonths: serializer.fromJson<int?>(json['paymentCycleMonths']),
      waterBillingMethod: serializer.fromJson<BillingMethod?>(
        json['waterBillingMethod'],
      ),
      waterUnitPrice: serializer.fromJson<double?>(json['waterUnitPrice']),
      waterMonthlyEstimate: serializer.fromJson<double?>(
        json['waterMonthlyEstimate'],
      ),
      electricityBillingMethod: serializer.fromJson<BillingMethod?>(
        json['electricityBillingMethod'],
      ),
      electricityUnitPrice: serializer.fromJson<double?>(
        json['electricityUnitPrice'],
      ),
      electricityMonthlyEstimate: serializer.fromJson<double?>(
        json['electricityMonthlyEstimate'],
      ),
      agencyFeeType: serializer.fromJson<AgencyFeeType?>(json['agencyFeeType']),
      agencyFeeValue: serializer.fromJson<double?>(json['agencyFeeValue']),
      minLeaseMonths: serializer.fromJson<int?>(json['minLeaseMonths']),
      availableFrom: serializer.fromJson<DateTime?>(json['availableFrom']),
      daylightDayLevel: serializer.fromJson<int?>(json['daylightDayLevel']),
      daylightDayLux: serializer.fromJson<double?>(json['daylightDayLux']),
      daylightDayNote: serializer.fromJson<String?>(json['daylightDayNote']),
      daylightNightLevel: serializer.fromJson<int?>(json['daylightNightLevel']),
      daylightNightLux: serializer.fromJson<double?>(json['daylightNightLux']),
      daylightNightNote: serializer.fromJson<String?>(
        json['daylightNightNote'],
      ),
      noiseDayLevel: serializer.fromJson<int?>(json['noiseDayLevel']),
      noiseDayDb: serializer.fromJson<double?>(json['noiseDayDb']),
      noiseDayNote: serializer.fromJson<String?>(json['noiseDayNote']),
      noiseNightLevel: serializer.fromJson<int?>(json['noiseNightLevel']),
      noiseNightDb: serializer.fromJson<double?>(json['noiseNightDb']),
      noiseNightNote: serializer.fromJson<String?>(json['noiseNightNote']),
      hygieneLevel: serializer.fromJson<int?>(json['hygieneLevel']),
      hygieneNote: serializer.fromJson<String?>(json['hygieneNote']),
      waterPressureLevel: serializer.fromJson<int?>(json['waterPressureLevel']),
      waterPressureNote: serializer.fromJson<String?>(
        json['waterPressureNote'],
      ),
      drainageLevel: serializer.fromJson<int?>(json['drainageLevel']),
      drainageNote: serializer.fromJson<String?>(json['drainageNote']),
      landlordImpression: serializer.fromJson<String?>(
        json['landlordImpression'],
      ),
      overallRating: serializer.fromJson<int?>(json['overallRating']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'address': serializer.toJson<String?>(address),
      'longitude': serializer.toJson<double?>(longitude),
      'latitude': serializer.toJson<double?>(latitude),
      'nearestDoorDistanceMeters': serializer.toJson<int?>(
        nearestDoorDistanceMeters,
      ),
      'fullAddressText': serializer.toJson<String?>(fullAddressText),
      'rentalType': serializer.toJson<RentalType?>(rentalType),
      'landlordType': serializer.toJson<LandlordType?>(landlordType),
      'viewingStatus': serializer.toJson<ViewingStatus>(viewingStatus),
      'viewingDate': serializer.toJson<DateTime?>(viewingDate),
      'landlordName': serializer.toJson<String?>(landlordName),
      'landlordPhone': serializer.toJson<String?>(landlordPhone),
      'landlordWechat': serializer.toJson<String?>(landlordWechat),
      'landlordContactNote': serializer.toJson<String?>(landlordContactNote),
      'buildingArea': serializer.toJson<double?>(buildingArea),
      'layoutRooms': serializer.toJson<int?>(layoutRooms),
      'layoutHalls': serializer.toJson<int?>(layoutHalls),
      'layoutBathrooms': serializer.toJson<int?>(layoutBathrooms),
      'floor': serializer.toJson<int?>(floor),
      'totalFloors': serializer.toJson<int?>(totalFloors),
      'hasElevator': serializer.toJson<bool?>(hasElevator),
      'orientation': serializer.toJson<Orientation?>(orientation),
      'decorationLevel': serializer.toJson<DecorationLevel?>(decorationLevel),
      'balcony': serializer.toJson<Balcony?>(balcony),
      'kitchenType': serializer.toJson<KitchenType?>(kitchenType),
      'bathroomCount': serializer.toJson<int?>(bathroomCount),
      'bathroomType': serializer.toJson<BathroomType?>(bathroomType),
      'bathroomWetDrySeparated': serializer.toJson<bool?>(
        bathroomWetDrySeparated,
      ),
      'monthlyRent': serializer.toJson<double?>(monthlyRent),
      'depositMonths': serializer.toJson<int?>(depositMonths),
      'paymentCycleMonths': serializer.toJson<int?>(paymentCycleMonths),
      'waterBillingMethod': serializer.toJson<BillingMethod?>(
        waterBillingMethod,
      ),
      'waterUnitPrice': serializer.toJson<double?>(waterUnitPrice),
      'waterMonthlyEstimate': serializer.toJson<double?>(waterMonthlyEstimate),
      'electricityBillingMethod': serializer.toJson<BillingMethod?>(
        electricityBillingMethod,
      ),
      'electricityUnitPrice': serializer.toJson<double?>(electricityUnitPrice),
      'electricityMonthlyEstimate': serializer.toJson<double?>(
        electricityMonthlyEstimate,
      ),
      'agencyFeeType': serializer.toJson<AgencyFeeType?>(agencyFeeType),
      'agencyFeeValue': serializer.toJson<double?>(agencyFeeValue),
      'minLeaseMonths': serializer.toJson<int?>(minLeaseMonths),
      'availableFrom': serializer.toJson<DateTime?>(availableFrom),
      'daylightDayLevel': serializer.toJson<int?>(daylightDayLevel),
      'daylightDayLux': serializer.toJson<double?>(daylightDayLux),
      'daylightDayNote': serializer.toJson<String?>(daylightDayNote),
      'daylightNightLevel': serializer.toJson<int?>(daylightNightLevel),
      'daylightNightLux': serializer.toJson<double?>(daylightNightLux),
      'daylightNightNote': serializer.toJson<String?>(daylightNightNote),
      'noiseDayLevel': serializer.toJson<int?>(noiseDayLevel),
      'noiseDayDb': serializer.toJson<double?>(noiseDayDb),
      'noiseDayNote': serializer.toJson<String?>(noiseDayNote),
      'noiseNightLevel': serializer.toJson<int?>(noiseNightLevel),
      'noiseNightDb': serializer.toJson<double?>(noiseNightDb),
      'noiseNightNote': serializer.toJson<String?>(noiseNightNote),
      'hygieneLevel': serializer.toJson<int?>(hygieneLevel),
      'hygieneNote': serializer.toJson<String?>(hygieneNote),
      'waterPressureLevel': serializer.toJson<int?>(waterPressureLevel),
      'waterPressureNote': serializer.toJson<String?>(waterPressureNote),
      'drainageLevel': serializer.toJson<int?>(drainageLevel),
      'drainageNote': serializer.toJson<String?>(drainageNote),
      'landlordImpression': serializer.toJson<String?>(landlordImpression),
      'overallRating': serializer.toJson<int?>(overallRating),
    };
  }

  Listing copyWith({
    int? id,
    String? name,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<String?> address = const Value.absent(),
    Value<double?> longitude = const Value.absent(),
    Value<double?> latitude = const Value.absent(),
    Value<int?> nearestDoorDistanceMeters = const Value.absent(),
    Value<String?> fullAddressText = const Value.absent(),
    Value<RentalType?> rentalType = const Value.absent(),
    Value<LandlordType?> landlordType = const Value.absent(),
    ViewingStatus? viewingStatus,
    Value<DateTime?> viewingDate = const Value.absent(),
    Value<String?> landlordName = const Value.absent(),
    Value<String?> landlordPhone = const Value.absent(),
    Value<String?> landlordWechat = const Value.absent(),
    Value<String?> landlordContactNote = const Value.absent(),
    Value<double?> buildingArea = const Value.absent(),
    Value<int?> layoutRooms = const Value.absent(),
    Value<int?> layoutHalls = const Value.absent(),
    Value<int?> layoutBathrooms = const Value.absent(),
    Value<int?> floor = const Value.absent(),
    Value<int?> totalFloors = const Value.absent(),
    Value<bool?> hasElevator = const Value.absent(),
    Value<Orientation?> orientation = const Value.absent(),
    Value<DecorationLevel?> decorationLevel = const Value.absent(),
    Value<Balcony?> balcony = const Value.absent(),
    Value<KitchenType?> kitchenType = const Value.absent(),
    Value<int?> bathroomCount = const Value.absent(),
    Value<BathroomType?> bathroomType = const Value.absent(),
    Value<bool?> bathroomWetDrySeparated = const Value.absent(),
    Value<double?> monthlyRent = const Value.absent(),
    Value<int?> depositMonths = const Value.absent(),
    Value<int?> paymentCycleMonths = const Value.absent(),
    Value<BillingMethod?> waterBillingMethod = const Value.absent(),
    Value<double?> waterUnitPrice = const Value.absent(),
    Value<double?> waterMonthlyEstimate = const Value.absent(),
    Value<BillingMethod?> electricityBillingMethod = const Value.absent(),
    Value<double?> electricityUnitPrice = const Value.absent(),
    Value<double?> electricityMonthlyEstimate = const Value.absent(),
    Value<AgencyFeeType?> agencyFeeType = const Value.absent(),
    Value<double?> agencyFeeValue = const Value.absent(),
    Value<int?> minLeaseMonths = const Value.absent(),
    Value<DateTime?> availableFrom = const Value.absent(),
    Value<int?> daylightDayLevel = const Value.absent(),
    Value<double?> daylightDayLux = const Value.absent(),
    Value<String?> daylightDayNote = const Value.absent(),
    Value<int?> daylightNightLevel = const Value.absent(),
    Value<double?> daylightNightLux = const Value.absent(),
    Value<String?> daylightNightNote = const Value.absent(),
    Value<int?> noiseDayLevel = const Value.absent(),
    Value<double?> noiseDayDb = const Value.absent(),
    Value<String?> noiseDayNote = const Value.absent(),
    Value<int?> noiseNightLevel = const Value.absent(),
    Value<double?> noiseNightDb = const Value.absent(),
    Value<String?> noiseNightNote = const Value.absent(),
    Value<int?> hygieneLevel = const Value.absent(),
    Value<String?> hygieneNote = const Value.absent(),
    Value<int?> waterPressureLevel = const Value.absent(),
    Value<String?> waterPressureNote = const Value.absent(),
    Value<int?> drainageLevel = const Value.absent(),
    Value<String?> drainageNote = const Value.absent(),
    Value<String?> landlordImpression = const Value.absent(),
    Value<int?> overallRating = const Value.absent(),
  }) => Listing(
    id: id ?? this.id,
    name: name ?? this.name,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    address: address.present ? address.value : this.address,
    longitude: longitude.present ? longitude.value : this.longitude,
    latitude: latitude.present ? latitude.value : this.latitude,
    nearestDoorDistanceMeters: nearestDoorDistanceMeters.present
        ? nearestDoorDistanceMeters.value
        : this.nearestDoorDistanceMeters,
    fullAddressText: fullAddressText.present
        ? fullAddressText.value
        : this.fullAddressText,
    rentalType: rentalType.present ? rentalType.value : this.rentalType,
    landlordType: landlordType.present ? landlordType.value : this.landlordType,
    viewingStatus: viewingStatus ?? this.viewingStatus,
    viewingDate: viewingDate.present ? viewingDate.value : this.viewingDate,
    landlordName: landlordName.present ? landlordName.value : this.landlordName,
    landlordPhone: landlordPhone.present
        ? landlordPhone.value
        : this.landlordPhone,
    landlordWechat: landlordWechat.present
        ? landlordWechat.value
        : this.landlordWechat,
    landlordContactNote: landlordContactNote.present
        ? landlordContactNote.value
        : this.landlordContactNote,
    buildingArea: buildingArea.present ? buildingArea.value : this.buildingArea,
    layoutRooms: layoutRooms.present ? layoutRooms.value : this.layoutRooms,
    layoutHalls: layoutHalls.present ? layoutHalls.value : this.layoutHalls,
    layoutBathrooms: layoutBathrooms.present
        ? layoutBathrooms.value
        : this.layoutBathrooms,
    floor: floor.present ? floor.value : this.floor,
    totalFloors: totalFloors.present ? totalFloors.value : this.totalFloors,
    hasElevator: hasElevator.present ? hasElevator.value : this.hasElevator,
    orientation: orientation.present ? orientation.value : this.orientation,
    decorationLevel: decorationLevel.present
        ? decorationLevel.value
        : this.decorationLevel,
    balcony: balcony.present ? balcony.value : this.balcony,
    kitchenType: kitchenType.present ? kitchenType.value : this.kitchenType,
    bathroomCount: bathroomCount.present
        ? bathroomCount.value
        : this.bathroomCount,
    bathroomType: bathroomType.present ? bathroomType.value : this.bathroomType,
    bathroomWetDrySeparated: bathroomWetDrySeparated.present
        ? bathroomWetDrySeparated.value
        : this.bathroomWetDrySeparated,
    monthlyRent: monthlyRent.present ? monthlyRent.value : this.monthlyRent,
    depositMonths: depositMonths.present
        ? depositMonths.value
        : this.depositMonths,
    paymentCycleMonths: paymentCycleMonths.present
        ? paymentCycleMonths.value
        : this.paymentCycleMonths,
    waterBillingMethod: waterBillingMethod.present
        ? waterBillingMethod.value
        : this.waterBillingMethod,
    waterUnitPrice: waterUnitPrice.present
        ? waterUnitPrice.value
        : this.waterUnitPrice,
    waterMonthlyEstimate: waterMonthlyEstimate.present
        ? waterMonthlyEstimate.value
        : this.waterMonthlyEstimate,
    electricityBillingMethod: electricityBillingMethod.present
        ? electricityBillingMethod.value
        : this.electricityBillingMethod,
    electricityUnitPrice: electricityUnitPrice.present
        ? electricityUnitPrice.value
        : this.electricityUnitPrice,
    electricityMonthlyEstimate: electricityMonthlyEstimate.present
        ? electricityMonthlyEstimate.value
        : this.electricityMonthlyEstimate,
    agencyFeeType: agencyFeeType.present
        ? agencyFeeType.value
        : this.agencyFeeType,
    agencyFeeValue: agencyFeeValue.present
        ? agencyFeeValue.value
        : this.agencyFeeValue,
    minLeaseMonths: minLeaseMonths.present
        ? minLeaseMonths.value
        : this.minLeaseMonths,
    availableFrom: availableFrom.present
        ? availableFrom.value
        : this.availableFrom,
    daylightDayLevel: daylightDayLevel.present
        ? daylightDayLevel.value
        : this.daylightDayLevel,
    daylightDayLux: daylightDayLux.present
        ? daylightDayLux.value
        : this.daylightDayLux,
    daylightDayNote: daylightDayNote.present
        ? daylightDayNote.value
        : this.daylightDayNote,
    daylightNightLevel: daylightNightLevel.present
        ? daylightNightLevel.value
        : this.daylightNightLevel,
    daylightNightLux: daylightNightLux.present
        ? daylightNightLux.value
        : this.daylightNightLux,
    daylightNightNote: daylightNightNote.present
        ? daylightNightNote.value
        : this.daylightNightNote,
    noiseDayLevel: noiseDayLevel.present
        ? noiseDayLevel.value
        : this.noiseDayLevel,
    noiseDayDb: noiseDayDb.present ? noiseDayDb.value : this.noiseDayDb,
    noiseDayNote: noiseDayNote.present ? noiseDayNote.value : this.noiseDayNote,
    noiseNightLevel: noiseNightLevel.present
        ? noiseNightLevel.value
        : this.noiseNightLevel,
    noiseNightDb: noiseNightDb.present ? noiseNightDb.value : this.noiseNightDb,
    noiseNightNote: noiseNightNote.present
        ? noiseNightNote.value
        : this.noiseNightNote,
    hygieneLevel: hygieneLevel.present ? hygieneLevel.value : this.hygieneLevel,
    hygieneNote: hygieneNote.present ? hygieneNote.value : this.hygieneNote,
    waterPressureLevel: waterPressureLevel.present
        ? waterPressureLevel.value
        : this.waterPressureLevel,
    waterPressureNote: waterPressureNote.present
        ? waterPressureNote.value
        : this.waterPressureNote,
    drainageLevel: drainageLevel.present
        ? drainageLevel.value
        : this.drainageLevel,
    drainageNote: drainageNote.present ? drainageNote.value : this.drainageNote,
    landlordImpression: landlordImpression.present
        ? landlordImpression.value
        : this.landlordImpression,
    overallRating: overallRating.present
        ? overallRating.value
        : this.overallRating,
  );
  Listing copyWithCompanion(ListingsCompanion data) {
    return Listing(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      address: data.address.present ? data.address.value : this.address,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      nearestDoorDistanceMeters: data.nearestDoorDistanceMeters.present
          ? data.nearestDoorDistanceMeters.value
          : this.nearestDoorDistanceMeters,
      fullAddressText: data.fullAddressText.present
          ? data.fullAddressText.value
          : this.fullAddressText,
      rentalType: data.rentalType.present
          ? data.rentalType.value
          : this.rentalType,
      landlordType: data.landlordType.present
          ? data.landlordType.value
          : this.landlordType,
      viewingStatus: data.viewingStatus.present
          ? data.viewingStatus.value
          : this.viewingStatus,
      viewingDate: data.viewingDate.present
          ? data.viewingDate.value
          : this.viewingDate,
      landlordName: data.landlordName.present
          ? data.landlordName.value
          : this.landlordName,
      landlordPhone: data.landlordPhone.present
          ? data.landlordPhone.value
          : this.landlordPhone,
      landlordWechat: data.landlordWechat.present
          ? data.landlordWechat.value
          : this.landlordWechat,
      landlordContactNote: data.landlordContactNote.present
          ? data.landlordContactNote.value
          : this.landlordContactNote,
      buildingArea: data.buildingArea.present
          ? data.buildingArea.value
          : this.buildingArea,
      layoutRooms: data.layoutRooms.present
          ? data.layoutRooms.value
          : this.layoutRooms,
      layoutHalls: data.layoutHalls.present
          ? data.layoutHalls.value
          : this.layoutHalls,
      layoutBathrooms: data.layoutBathrooms.present
          ? data.layoutBathrooms.value
          : this.layoutBathrooms,
      floor: data.floor.present ? data.floor.value : this.floor,
      totalFloors: data.totalFloors.present
          ? data.totalFloors.value
          : this.totalFloors,
      hasElevator: data.hasElevator.present
          ? data.hasElevator.value
          : this.hasElevator,
      orientation: data.orientation.present
          ? data.orientation.value
          : this.orientation,
      decorationLevel: data.decorationLevel.present
          ? data.decorationLevel.value
          : this.decorationLevel,
      balcony: data.balcony.present ? data.balcony.value : this.balcony,
      kitchenType: data.kitchenType.present
          ? data.kitchenType.value
          : this.kitchenType,
      bathroomCount: data.bathroomCount.present
          ? data.bathroomCount.value
          : this.bathroomCount,
      bathroomType: data.bathroomType.present
          ? data.bathroomType.value
          : this.bathroomType,
      bathroomWetDrySeparated: data.bathroomWetDrySeparated.present
          ? data.bathroomWetDrySeparated.value
          : this.bathroomWetDrySeparated,
      monthlyRent: data.monthlyRent.present
          ? data.monthlyRent.value
          : this.monthlyRent,
      depositMonths: data.depositMonths.present
          ? data.depositMonths.value
          : this.depositMonths,
      paymentCycleMonths: data.paymentCycleMonths.present
          ? data.paymentCycleMonths.value
          : this.paymentCycleMonths,
      waterBillingMethod: data.waterBillingMethod.present
          ? data.waterBillingMethod.value
          : this.waterBillingMethod,
      waterUnitPrice: data.waterUnitPrice.present
          ? data.waterUnitPrice.value
          : this.waterUnitPrice,
      waterMonthlyEstimate: data.waterMonthlyEstimate.present
          ? data.waterMonthlyEstimate.value
          : this.waterMonthlyEstimate,
      electricityBillingMethod: data.electricityBillingMethod.present
          ? data.electricityBillingMethod.value
          : this.electricityBillingMethod,
      electricityUnitPrice: data.electricityUnitPrice.present
          ? data.electricityUnitPrice.value
          : this.electricityUnitPrice,
      electricityMonthlyEstimate: data.electricityMonthlyEstimate.present
          ? data.electricityMonthlyEstimate.value
          : this.electricityMonthlyEstimate,
      agencyFeeType: data.agencyFeeType.present
          ? data.agencyFeeType.value
          : this.agencyFeeType,
      agencyFeeValue: data.agencyFeeValue.present
          ? data.agencyFeeValue.value
          : this.agencyFeeValue,
      minLeaseMonths: data.minLeaseMonths.present
          ? data.minLeaseMonths.value
          : this.minLeaseMonths,
      availableFrom: data.availableFrom.present
          ? data.availableFrom.value
          : this.availableFrom,
      daylightDayLevel: data.daylightDayLevel.present
          ? data.daylightDayLevel.value
          : this.daylightDayLevel,
      daylightDayLux: data.daylightDayLux.present
          ? data.daylightDayLux.value
          : this.daylightDayLux,
      daylightDayNote: data.daylightDayNote.present
          ? data.daylightDayNote.value
          : this.daylightDayNote,
      daylightNightLevel: data.daylightNightLevel.present
          ? data.daylightNightLevel.value
          : this.daylightNightLevel,
      daylightNightLux: data.daylightNightLux.present
          ? data.daylightNightLux.value
          : this.daylightNightLux,
      daylightNightNote: data.daylightNightNote.present
          ? data.daylightNightNote.value
          : this.daylightNightNote,
      noiseDayLevel: data.noiseDayLevel.present
          ? data.noiseDayLevel.value
          : this.noiseDayLevel,
      noiseDayDb: data.noiseDayDb.present
          ? data.noiseDayDb.value
          : this.noiseDayDb,
      noiseDayNote: data.noiseDayNote.present
          ? data.noiseDayNote.value
          : this.noiseDayNote,
      noiseNightLevel: data.noiseNightLevel.present
          ? data.noiseNightLevel.value
          : this.noiseNightLevel,
      noiseNightDb: data.noiseNightDb.present
          ? data.noiseNightDb.value
          : this.noiseNightDb,
      noiseNightNote: data.noiseNightNote.present
          ? data.noiseNightNote.value
          : this.noiseNightNote,
      hygieneLevel: data.hygieneLevel.present
          ? data.hygieneLevel.value
          : this.hygieneLevel,
      hygieneNote: data.hygieneNote.present
          ? data.hygieneNote.value
          : this.hygieneNote,
      waterPressureLevel: data.waterPressureLevel.present
          ? data.waterPressureLevel.value
          : this.waterPressureLevel,
      waterPressureNote: data.waterPressureNote.present
          ? data.waterPressureNote.value
          : this.waterPressureNote,
      drainageLevel: data.drainageLevel.present
          ? data.drainageLevel.value
          : this.drainageLevel,
      drainageNote: data.drainageNote.present
          ? data.drainageNote.value
          : this.drainageNote,
      landlordImpression: data.landlordImpression.present
          ? data.landlordImpression.value
          : this.landlordImpression,
      overallRating: data.overallRating.present
          ? data.overallRating.value
          : this.overallRating,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Listing(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('address: $address, ')
          ..write('longitude: $longitude, ')
          ..write('latitude: $latitude, ')
          ..write('nearestDoorDistanceMeters: $nearestDoorDistanceMeters, ')
          ..write('fullAddressText: $fullAddressText, ')
          ..write('rentalType: $rentalType, ')
          ..write('landlordType: $landlordType, ')
          ..write('viewingStatus: $viewingStatus, ')
          ..write('viewingDate: $viewingDate, ')
          ..write('landlordName: $landlordName, ')
          ..write('landlordPhone: $landlordPhone, ')
          ..write('landlordWechat: $landlordWechat, ')
          ..write('landlordContactNote: $landlordContactNote, ')
          ..write('buildingArea: $buildingArea, ')
          ..write('layoutRooms: $layoutRooms, ')
          ..write('layoutHalls: $layoutHalls, ')
          ..write('layoutBathrooms: $layoutBathrooms, ')
          ..write('floor: $floor, ')
          ..write('totalFloors: $totalFloors, ')
          ..write('hasElevator: $hasElevator, ')
          ..write('orientation: $orientation, ')
          ..write('decorationLevel: $decorationLevel, ')
          ..write('balcony: $balcony, ')
          ..write('kitchenType: $kitchenType, ')
          ..write('bathroomCount: $bathroomCount, ')
          ..write('bathroomType: $bathroomType, ')
          ..write('bathroomWetDrySeparated: $bathroomWetDrySeparated, ')
          ..write('monthlyRent: $monthlyRent, ')
          ..write('depositMonths: $depositMonths, ')
          ..write('paymentCycleMonths: $paymentCycleMonths, ')
          ..write('waterBillingMethod: $waterBillingMethod, ')
          ..write('waterUnitPrice: $waterUnitPrice, ')
          ..write('waterMonthlyEstimate: $waterMonthlyEstimate, ')
          ..write('electricityBillingMethod: $electricityBillingMethod, ')
          ..write('electricityUnitPrice: $electricityUnitPrice, ')
          ..write('electricityMonthlyEstimate: $electricityMonthlyEstimate, ')
          ..write('agencyFeeType: $agencyFeeType, ')
          ..write('agencyFeeValue: $agencyFeeValue, ')
          ..write('minLeaseMonths: $minLeaseMonths, ')
          ..write('availableFrom: $availableFrom, ')
          ..write('daylightDayLevel: $daylightDayLevel, ')
          ..write('daylightDayLux: $daylightDayLux, ')
          ..write('daylightDayNote: $daylightDayNote, ')
          ..write('daylightNightLevel: $daylightNightLevel, ')
          ..write('daylightNightLux: $daylightNightLux, ')
          ..write('daylightNightNote: $daylightNightNote, ')
          ..write('noiseDayLevel: $noiseDayLevel, ')
          ..write('noiseDayDb: $noiseDayDb, ')
          ..write('noiseDayNote: $noiseDayNote, ')
          ..write('noiseNightLevel: $noiseNightLevel, ')
          ..write('noiseNightDb: $noiseNightDb, ')
          ..write('noiseNightNote: $noiseNightNote, ')
          ..write('hygieneLevel: $hygieneLevel, ')
          ..write('hygieneNote: $hygieneNote, ')
          ..write('waterPressureLevel: $waterPressureLevel, ')
          ..write('waterPressureNote: $waterPressureNote, ')
          ..write('drainageLevel: $drainageLevel, ')
          ..write('drainageNote: $drainageNote, ')
          ..write('landlordImpression: $landlordImpression, ')
          ..write('overallRating: $overallRating')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    name,
    createdAt,
    updatedAt,
    address,
    longitude,
    latitude,
    nearestDoorDistanceMeters,
    fullAddressText,
    rentalType,
    landlordType,
    viewingStatus,
    viewingDate,
    landlordName,
    landlordPhone,
    landlordWechat,
    landlordContactNote,
    buildingArea,
    layoutRooms,
    layoutHalls,
    layoutBathrooms,
    floor,
    totalFloors,
    hasElevator,
    orientation,
    decorationLevel,
    balcony,
    kitchenType,
    bathroomCount,
    bathroomType,
    bathroomWetDrySeparated,
    monthlyRent,
    depositMonths,
    paymentCycleMonths,
    waterBillingMethod,
    waterUnitPrice,
    waterMonthlyEstimate,
    electricityBillingMethod,
    electricityUnitPrice,
    electricityMonthlyEstimate,
    agencyFeeType,
    agencyFeeValue,
    minLeaseMonths,
    availableFrom,
    daylightDayLevel,
    daylightDayLux,
    daylightDayNote,
    daylightNightLevel,
    daylightNightLux,
    daylightNightNote,
    noiseDayLevel,
    noiseDayDb,
    noiseDayNote,
    noiseNightLevel,
    noiseNightDb,
    noiseNightNote,
    hygieneLevel,
    hygieneNote,
    waterPressureLevel,
    waterPressureNote,
    drainageLevel,
    drainageNote,
    landlordImpression,
    overallRating,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Listing &&
          other.id == this.id &&
          other.name == this.name &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.address == this.address &&
          other.longitude == this.longitude &&
          other.latitude == this.latitude &&
          other.nearestDoorDistanceMeters == this.nearestDoorDistanceMeters &&
          other.fullAddressText == this.fullAddressText &&
          other.rentalType == this.rentalType &&
          other.landlordType == this.landlordType &&
          other.viewingStatus == this.viewingStatus &&
          other.viewingDate == this.viewingDate &&
          other.landlordName == this.landlordName &&
          other.landlordPhone == this.landlordPhone &&
          other.landlordWechat == this.landlordWechat &&
          other.landlordContactNote == this.landlordContactNote &&
          other.buildingArea == this.buildingArea &&
          other.layoutRooms == this.layoutRooms &&
          other.layoutHalls == this.layoutHalls &&
          other.layoutBathrooms == this.layoutBathrooms &&
          other.floor == this.floor &&
          other.totalFloors == this.totalFloors &&
          other.hasElevator == this.hasElevator &&
          other.orientation == this.orientation &&
          other.decorationLevel == this.decorationLevel &&
          other.balcony == this.balcony &&
          other.kitchenType == this.kitchenType &&
          other.bathroomCount == this.bathroomCount &&
          other.bathroomType == this.bathroomType &&
          other.bathroomWetDrySeparated == this.bathroomWetDrySeparated &&
          other.monthlyRent == this.monthlyRent &&
          other.depositMonths == this.depositMonths &&
          other.paymentCycleMonths == this.paymentCycleMonths &&
          other.waterBillingMethod == this.waterBillingMethod &&
          other.waterUnitPrice == this.waterUnitPrice &&
          other.waterMonthlyEstimate == this.waterMonthlyEstimate &&
          other.electricityBillingMethod == this.electricityBillingMethod &&
          other.electricityUnitPrice == this.electricityUnitPrice &&
          other.electricityMonthlyEstimate == this.electricityMonthlyEstimate &&
          other.agencyFeeType == this.agencyFeeType &&
          other.agencyFeeValue == this.agencyFeeValue &&
          other.minLeaseMonths == this.minLeaseMonths &&
          other.availableFrom == this.availableFrom &&
          other.daylightDayLevel == this.daylightDayLevel &&
          other.daylightDayLux == this.daylightDayLux &&
          other.daylightDayNote == this.daylightDayNote &&
          other.daylightNightLevel == this.daylightNightLevel &&
          other.daylightNightLux == this.daylightNightLux &&
          other.daylightNightNote == this.daylightNightNote &&
          other.noiseDayLevel == this.noiseDayLevel &&
          other.noiseDayDb == this.noiseDayDb &&
          other.noiseDayNote == this.noiseDayNote &&
          other.noiseNightLevel == this.noiseNightLevel &&
          other.noiseNightDb == this.noiseNightDb &&
          other.noiseNightNote == this.noiseNightNote &&
          other.hygieneLevel == this.hygieneLevel &&
          other.hygieneNote == this.hygieneNote &&
          other.waterPressureLevel == this.waterPressureLevel &&
          other.waterPressureNote == this.waterPressureNote &&
          other.drainageLevel == this.drainageLevel &&
          other.drainageNote == this.drainageNote &&
          other.landlordImpression == this.landlordImpression &&
          other.overallRating == this.overallRating);
}

class ListingsCompanion extends UpdateCompanion<Listing> {
  final Value<int> id;
  final Value<String> name;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<String?> address;
  final Value<double?> longitude;
  final Value<double?> latitude;
  final Value<int?> nearestDoorDistanceMeters;
  final Value<String?> fullAddressText;
  final Value<RentalType?> rentalType;
  final Value<LandlordType?> landlordType;
  final Value<ViewingStatus> viewingStatus;
  final Value<DateTime?> viewingDate;
  final Value<String?> landlordName;
  final Value<String?> landlordPhone;
  final Value<String?> landlordWechat;
  final Value<String?> landlordContactNote;
  final Value<double?> buildingArea;
  final Value<int?> layoutRooms;
  final Value<int?> layoutHalls;
  final Value<int?> layoutBathrooms;
  final Value<int?> floor;
  final Value<int?> totalFloors;
  final Value<bool?> hasElevator;
  final Value<Orientation?> orientation;
  final Value<DecorationLevel?> decorationLevel;
  final Value<Balcony?> balcony;
  final Value<KitchenType?> kitchenType;
  final Value<int?> bathroomCount;
  final Value<BathroomType?> bathroomType;
  final Value<bool?> bathroomWetDrySeparated;
  final Value<double?> monthlyRent;
  final Value<int?> depositMonths;
  final Value<int?> paymentCycleMonths;
  final Value<BillingMethod?> waterBillingMethod;
  final Value<double?> waterUnitPrice;
  final Value<double?> waterMonthlyEstimate;
  final Value<BillingMethod?> electricityBillingMethod;
  final Value<double?> electricityUnitPrice;
  final Value<double?> electricityMonthlyEstimate;
  final Value<AgencyFeeType?> agencyFeeType;
  final Value<double?> agencyFeeValue;
  final Value<int?> minLeaseMonths;
  final Value<DateTime?> availableFrom;
  final Value<int?> daylightDayLevel;
  final Value<double?> daylightDayLux;
  final Value<String?> daylightDayNote;
  final Value<int?> daylightNightLevel;
  final Value<double?> daylightNightLux;
  final Value<String?> daylightNightNote;
  final Value<int?> noiseDayLevel;
  final Value<double?> noiseDayDb;
  final Value<String?> noiseDayNote;
  final Value<int?> noiseNightLevel;
  final Value<double?> noiseNightDb;
  final Value<String?> noiseNightNote;
  final Value<int?> hygieneLevel;
  final Value<String?> hygieneNote;
  final Value<int?> waterPressureLevel;
  final Value<String?> waterPressureNote;
  final Value<int?> drainageLevel;
  final Value<String?> drainageNote;
  final Value<String?> landlordImpression;
  final Value<int?> overallRating;
  const ListingsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.address = const Value.absent(),
    this.longitude = const Value.absent(),
    this.latitude = const Value.absent(),
    this.nearestDoorDistanceMeters = const Value.absent(),
    this.fullAddressText = const Value.absent(),
    this.rentalType = const Value.absent(),
    this.landlordType = const Value.absent(),
    this.viewingStatus = const Value.absent(),
    this.viewingDate = const Value.absent(),
    this.landlordName = const Value.absent(),
    this.landlordPhone = const Value.absent(),
    this.landlordWechat = const Value.absent(),
    this.landlordContactNote = const Value.absent(),
    this.buildingArea = const Value.absent(),
    this.layoutRooms = const Value.absent(),
    this.layoutHalls = const Value.absent(),
    this.layoutBathrooms = const Value.absent(),
    this.floor = const Value.absent(),
    this.totalFloors = const Value.absent(),
    this.hasElevator = const Value.absent(),
    this.orientation = const Value.absent(),
    this.decorationLevel = const Value.absent(),
    this.balcony = const Value.absent(),
    this.kitchenType = const Value.absent(),
    this.bathroomCount = const Value.absent(),
    this.bathroomType = const Value.absent(),
    this.bathroomWetDrySeparated = const Value.absent(),
    this.monthlyRent = const Value.absent(),
    this.depositMonths = const Value.absent(),
    this.paymentCycleMonths = const Value.absent(),
    this.waterBillingMethod = const Value.absent(),
    this.waterUnitPrice = const Value.absent(),
    this.waterMonthlyEstimate = const Value.absent(),
    this.electricityBillingMethod = const Value.absent(),
    this.electricityUnitPrice = const Value.absent(),
    this.electricityMonthlyEstimate = const Value.absent(),
    this.agencyFeeType = const Value.absent(),
    this.agencyFeeValue = const Value.absent(),
    this.minLeaseMonths = const Value.absent(),
    this.availableFrom = const Value.absent(),
    this.daylightDayLevel = const Value.absent(),
    this.daylightDayLux = const Value.absent(),
    this.daylightDayNote = const Value.absent(),
    this.daylightNightLevel = const Value.absent(),
    this.daylightNightLux = const Value.absent(),
    this.daylightNightNote = const Value.absent(),
    this.noiseDayLevel = const Value.absent(),
    this.noiseDayDb = const Value.absent(),
    this.noiseDayNote = const Value.absent(),
    this.noiseNightLevel = const Value.absent(),
    this.noiseNightDb = const Value.absent(),
    this.noiseNightNote = const Value.absent(),
    this.hygieneLevel = const Value.absent(),
    this.hygieneNote = const Value.absent(),
    this.waterPressureLevel = const Value.absent(),
    this.waterPressureNote = const Value.absent(),
    this.drainageLevel = const Value.absent(),
    this.drainageNote = const Value.absent(),
    this.landlordImpression = const Value.absent(),
    this.overallRating = const Value.absent(),
  });
  ListingsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.address = const Value.absent(),
    this.longitude = const Value.absent(),
    this.latitude = const Value.absent(),
    this.nearestDoorDistanceMeters = const Value.absent(),
    this.fullAddressText = const Value.absent(),
    this.rentalType = const Value.absent(),
    this.landlordType = const Value.absent(),
    required ViewingStatus viewingStatus,
    this.viewingDate = const Value.absent(),
    this.landlordName = const Value.absent(),
    this.landlordPhone = const Value.absent(),
    this.landlordWechat = const Value.absent(),
    this.landlordContactNote = const Value.absent(),
    this.buildingArea = const Value.absent(),
    this.layoutRooms = const Value.absent(),
    this.layoutHalls = const Value.absent(),
    this.layoutBathrooms = const Value.absent(),
    this.floor = const Value.absent(),
    this.totalFloors = const Value.absent(),
    this.hasElevator = const Value.absent(),
    this.orientation = const Value.absent(),
    this.decorationLevel = const Value.absent(),
    this.balcony = const Value.absent(),
    this.kitchenType = const Value.absent(),
    this.bathroomCount = const Value.absent(),
    this.bathroomType = const Value.absent(),
    this.bathroomWetDrySeparated = const Value.absent(),
    this.monthlyRent = const Value.absent(),
    this.depositMonths = const Value.absent(),
    this.paymentCycleMonths = const Value.absent(),
    this.waterBillingMethod = const Value.absent(),
    this.waterUnitPrice = const Value.absent(),
    this.waterMonthlyEstimate = const Value.absent(),
    this.electricityBillingMethod = const Value.absent(),
    this.electricityUnitPrice = const Value.absent(),
    this.electricityMonthlyEstimate = const Value.absent(),
    this.agencyFeeType = const Value.absent(),
    this.agencyFeeValue = const Value.absent(),
    this.minLeaseMonths = const Value.absent(),
    this.availableFrom = const Value.absent(),
    this.daylightDayLevel = const Value.absent(),
    this.daylightDayLux = const Value.absent(),
    this.daylightDayNote = const Value.absent(),
    this.daylightNightLevel = const Value.absent(),
    this.daylightNightLux = const Value.absent(),
    this.daylightNightNote = const Value.absent(),
    this.noiseDayLevel = const Value.absent(),
    this.noiseDayDb = const Value.absent(),
    this.noiseDayNote = const Value.absent(),
    this.noiseNightLevel = const Value.absent(),
    this.noiseNightDb = const Value.absent(),
    this.noiseNightNote = const Value.absent(),
    this.hygieneLevel = const Value.absent(),
    this.hygieneNote = const Value.absent(),
    this.waterPressureLevel = const Value.absent(),
    this.waterPressureNote = const Value.absent(),
    this.drainageLevel = const Value.absent(),
    this.drainageNote = const Value.absent(),
    this.landlordImpression = const Value.absent(),
    this.overallRating = const Value.absent(),
  }) : name = Value(name),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       viewingStatus = Value(viewingStatus);
  static Insertable<Listing> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<String>? address,
    Expression<double>? longitude,
    Expression<double>? latitude,
    Expression<int>? nearestDoorDistanceMeters,
    Expression<String>? fullAddressText,
    Expression<String>? rentalType,
    Expression<String>? landlordType,
    Expression<String>? viewingStatus,
    Expression<DateTime>? viewingDate,
    Expression<String>? landlordName,
    Expression<String>? landlordPhone,
    Expression<String>? landlordWechat,
    Expression<String>? landlordContactNote,
    Expression<double>? buildingArea,
    Expression<int>? layoutRooms,
    Expression<int>? layoutHalls,
    Expression<int>? layoutBathrooms,
    Expression<int>? floor,
    Expression<int>? totalFloors,
    Expression<bool>? hasElevator,
    Expression<String>? orientation,
    Expression<String>? decorationLevel,
    Expression<String>? balcony,
    Expression<String>? kitchenType,
    Expression<int>? bathroomCount,
    Expression<String>? bathroomType,
    Expression<bool>? bathroomWetDrySeparated,
    Expression<double>? monthlyRent,
    Expression<int>? depositMonths,
    Expression<int>? paymentCycleMonths,
    Expression<String>? waterBillingMethod,
    Expression<double>? waterUnitPrice,
    Expression<double>? waterMonthlyEstimate,
    Expression<String>? electricityBillingMethod,
    Expression<double>? electricityUnitPrice,
    Expression<double>? electricityMonthlyEstimate,
    Expression<String>? agencyFeeType,
    Expression<double>? agencyFeeValue,
    Expression<int>? minLeaseMonths,
    Expression<DateTime>? availableFrom,
    Expression<int>? daylightDayLevel,
    Expression<double>? daylightDayLux,
    Expression<String>? daylightDayNote,
    Expression<int>? daylightNightLevel,
    Expression<double>? daylightNightLux,
    Expression<String>? daylightNightNote,
    Expression<int>? noiseDayLevel,
    Expression<double>? noiseDayDb,
    Expression<String>? noiseDayNote,
    Expression<int>? noiseNightLevel,
    Expression<double>? noiseNightDb,
    Expression<String>? noiseNightNote,
    Expression<int>? hygieneLevel,
    Expression<String>? hygieneNote,
    Expression<int>? waterPressureLevel,
    Expression<String>? waterPressureNote,
    Expression<int>? drainageLevel,
    Expression<String>? drainageNote,
    Expression<String>? landlordImpression,
    Expression<int>? overallRating,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (address != null) 'address': address,
      if (longitude != null) 'longitude': longitude,
      if (latitude != null) 'latitude': latitude,
      if (nearestDoorDistanceMeters != null)
        'nearest_door_distance_meters': nearestDoorDistanceMeters,
      if (fullAddressText != null) 'full_address_text': fullAddressText,
      if (rentalType != null) 'rental_type': rentalType,
      if (landlordType != null) 'landlord_type': landlordType,
      if (viewingStatus != null) 'viewing_status': viewingStatus,
      if (viewingDate != null) 'viewing_date': viewingDate,
      if (landlordName != null) 'landlord_name': landlordName,
      if (landlordPhone != null) 'landlord_phone': landlordPhone,
      if (landlordWechat != null) 'landlord_wechat': landlordWechat,
      if (landlordContactNote != null)
        'landlord_contact_note': landlordContactNote,
      if (buildingArea != null) 'building_area': buildingArea,
      if (layoutRooms != null) 'layout_rooms': layoutRooms,
      if (layoutHalls != null) 'layout_halls': layoutHalls,
      if (layoutBathrooms != null) 'layout_bathrooms': layoutBathrooms,
      if (floor != null) 'floor': floor,
      if (totalFloors != null) 'total_floors': totalFloors,
      if (hasElevator != null) 'has_elevator': hasElevator,
      if (orientation != null) 'orientation': orientation,
      if (decorationLevel != null) 'decoration_level': decorationLevel,
      if (balcony != null) 'balcony': balcony,
      if (kitchenType != null) 'kitchen_type': kitchenType,
      if (bathroomCount != null) 'bathroom_count': bathroomCount,
      if (bathroomType != null) 'bathroom_type': bathroomType,
      if (bathroomWetDrySeparated != null)
        'bathroom_wet_dry_separated': bathroomWetDrySeparated,
      if (monthlyRent != null) 'monthly_rent': monthlyRent,
      if (depositMonths != null) 'deposit_months': depositMonths,
      if (paymentCycleMonths != null)
        'payment_cycle_months': paymentCycleMonths,
      if (waterBillingMethod != null)
        'water_billing_method': waterBillingMethod,
      if (waterUnitPrice != null) 'water_unit_price': waterUnitPrice,
      if (waterMonthlyEstimate != null)
        'water_monthly_estimate': waterMonthlyEstimate,
      if (electricityBillingMethod != null)
        'electricity_billing_method': electricityBillingMethod,
      if (electricityUnitPrice != null)
        'electricity_unit_price': electricityUnitPrice,
      if (electricityMonthlyEstimate != null)
        'electricity_monthly_estimate': electricityMonthlyEstimate,
      if (agencyFeeType != null) 'agency_fee_type': agencyFeeType,
      if (agencyFeeValue != null) 'agency_fee_value': agencyFeeValue,
      if (minLeaseMonths != null) 'min_lease_months': minLeaseMonths,
      if (availableFrom != null) 'available_from': availableFrom,
      if (daylightDayLevel != null) 'daylight_day_level': daylightDayLevel,
      if (daylightDayLux != null) 'daylight_day_lux': daylightDayLux,
      if (daylightDayNote != null) 'daylight_day_note': daylightDayNote,
      if (daylightNightLevel != null)
        'daylight_night_level': daylightNightLevel,
      if (daylightNightLux != null) 'daylight_night_lux': daylightNightLux,
      if (daylightNightNote != null) 'daylight_night_note': daylightNightNote,
      if (noiseDayLevel != null) 'noise_day_level': noiseDayLevel,
      if (noiseDayDb != null) 'noise_day_db': noiseDayDb,
      if (noiseDayNote != null) 'noise_day_note': noiseDayNote,
      if (noiseNightLevel != null) 'noise_night_level': noiseNightLevel,
      if (noiseNightDb != null) 'noise_night_db': noiseNightDb,
      if (noiseNightNote != null) 'noise_night_note': noiseNightNote,
      if (hygieneLevel != null) 'hygiene_level': hygieneLevel,
      if (hygieneNote != null) 'hygiene_note': hygieneNote,
      if (waterPressureLevel != null)
        'water_pressure_level': waterPressureLevel,
      if (waterPressureNote != null) 'water_pressure_note': waterPressureNote,
      if (drainageLevel != null) 'drainage_level': drainageLevel,
      if (drainageNote != null) 'drainage_note': drainageNote,
      if (landlordImpression != null) 'landlord_impression': landlordImpression,
      if (overallRating != null) 'overall_rating': overallRating,
    });
  }

  ListingsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<String?>? address,
    Value<double?>? longitude,
    Value<double?>? latitude,
    Value<int?>? nearestDoorDistanceMeters,
    Value<String?>? fullAddressText,
    Value<RentalType?>? rentalType,
    Value<LandlordType?>? landlordType,
    Value<ViewingStatus>? viewingStatus,
    Value<DateTime?>? viewingDate,
    Value<String?>? landlordName,
    Value<String?>? landlordPhone,
    Value<String?>? landlordWechat,
    Value<String?>? landlordContactNote,
    Value<double?>? buildingArea,
    Value<int?>? layoutRooms,
    Value<int?>? layoutHalls,
    Value<int?>? layoutBathrooms,
    Value<int?>? floor,
    Value<int?>? totalFloors,
    Value<bool?>? hasElevator,
    Value<Orientation?>? orientation,
    Value<DecorationLevel?>? decorationLevel,
    Value<Balcony?>? balcony,
    Value<KitchenType?>? kitchenType,
    Value<int?>? bathroomCount,
    Value<BathroomType?>? bathroomType,
    Value<bool?>? bathroomWetDrySeparated,
    Value<double?>? monthlyRent,
    Value<int?>? depositMonths,
    Value<int?>? paymentCycleMonths,
    Value<BillingMethod?>? waterBillingMethod,
    Value<double?>? waterUnitPrice,
    Value<double?>? waterMonthlyEstimate,
    Value<BillingMethod?>? electricityBillingMethod,
    Value<double?>? electricityUnitPrice,
    Value<double?>? electricityMonthlyEstimate,
    Value<AgencyFeeType?>? agencyFeeType,
    Value<double?>? agencyFeeValue,
    Value<int?>? minLeaseMonths,
    Value<DateTime?>? availableFrom,
    Value<int?>? daylightDayLevel,
    Value<double?>? daylightDayLux,
    Value<String?>? daylightDayNote,
    Value<int?>? daylightNightLevel,
    Value<double?>? daylightNightLux,
    Value<String?>? daylightNightNote,
    Value<int?>? noiseDayLevel,
    Value<double?>? noiseDayDb,
    Value<String?>? noiseDayNote,
    Value<int?>? noiseNightLevel,
    Value<double?>? noiseNightDb,
    Value<String?>? noiseNightNote,
    Value<int?>? hygieneLevel,
    Value<String?>? hygieneNote,
    Value<int?>? waterPressureLevel,
    Value<String?>? waterPressureNote,
    Value<int?>? drainageLevel,
    Value<String?>? drainageNote,
    Value<String?>? landlordImpression,
    Value<int?>? overallRating,
  }) {
    return ListingsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      address: address ?? this.address,
      longitude: longitude ?? this.longitude,
      latitude: latitude ?? this.latitude,
      nearestDoorDistanceMeters:
          nearestDoorDistanceMeters ?? this.nearestDoorDistanceMeters,
      fullAddressText: fullAddressText ?? this.fullAddressText,
      rentalType: rentalType ?? this.rentalType,
      landlordType: landlordType ?? this.landlordType,
      viewingStatus: viewingStatus ?? this.viewingStatus,
      viewingDate: viewingDate ?? this.viewingDate,
      landlordName: landlordName ?? this.landlordName,
      landlordPhone: landlordPhone ?? this.landlordPhone,
      landlordWechat: landlordWechat ?? this.landlordWechat,
      landlordContactNote: landlordContactNote ?? this.landlordContactNote,
      buildingArea: buildingArea ?? this.buildingArea,
      layoutRooms: layoutRooms ?? this.layoutRooms,
      layoutHalls: layoutHalls ?? this.layoutHalls,
      layoutBathrooms: layoutBathrooms ?? this.layoutBathrooms,
      floor: floor ?? this.floor,
      totalFloors: totalFloors ?? this.totalFloors,
      hasElevator: hasElevator ?? this.hasElevator,
      orientation: orientation ?? this.orientation,
      decorationLevel: decorationLevel ?? this.decorationLevel,
      balcony: balcony ?? this.balcony,
      kitchenType: kitchenType ?? this.kitchenType,
      bathroomCount: bathroomCount ?? this.bathroomCount,
      bathroomType: bathroomType ?? this.bathroomType,
      bathroomWetDrySeparated:
          bathroomWetDrySeparated ?? this.bathroomWetDrySeparated,
      monthlyRent: monthlyRent ?? this.monthlyRent,
      depositMonths: depositMonths ?? this.depositMonths,
      paymentCycleMonths: paymentCycleMonths ?? this.paymentCycleMonths,
      waterBillingMethod: waterBillingMethod ?? this.waterBillingMethod,
      waterUnitPrice: waterUnitPrice ?? this.waterUnitPrice,
      waterMonthlyEstimate: waterMonthlyEstimate ?? this.waterMonthlyEstimate,
      electricityBillingMethod:
          electricityBillingMethod ?? this.electricityBillingMethod,
      electricityUnitPrice: electricityUnitPrice ?? this.electricityUnitPrice,
      electricityMonthlyEstimate:
          electricityMonthlyEstimate ?? this.electricityMonthlyEstimate,
      agencyFeeType: agencyFeeType ?? this.agencyFeeType,
      agencyFeeValue: agencyFeeValue ?? this.agencyFeeValue,
      minLeaseMonths: minLeaseMonths ?? this.minLeaseMonths,
      availableFrom: availableFrom ?? this.availableFrom,
      daylightDayLevel: daylightDayLevel ?? this.daylightDayLevel,
      daylightDayLux: daylightDayLux ?? this.daylightDayLux,
      daylightDayNote: daylightDayNote ?? this.daylightDayNote,
      daylightNightLevel: daylightNightLevel ?? this.daylightNightLevel,
      daylightNightLux: daylightNightLux ?? this.daylightNightLux,
      daylightNightNote: daylightNightNote ?? this.daylightNightNote,
      noiseDayLevel: noiseDayLevel ?? this.noiseDayLevel,
      noiseDayDb: noiseDayDb ?? this.noiseDayDb,
      noiseDayNote: noiseDayNote ?? this.noiseDayNote,
      noiseNightLevel: noiseNightLevel ?? this.noiseNightLevel,
      noiseNightDb: noiseNightDb ?? this.noiseNightDb,
      noiseNightNote: noiseNightNote ?? this.noiseNightNote,
      hygieneLevel: hygieneLevel ?? this.hygieneLevel,
      hygieneNote: hygieneNote ?? this.hygieneNote,
      waterPressureLevel: waterPressureLevel ?? this.waterPressureLevel,
      waterPressureNote: waterPressureNote ?? this.waterPressureNote,
      drainageLevel: drainageLevel ?? this.drainageLevel,
      drainageNote: drainageNote ?? this.drainageNote,
      landlordImpression: landlordImpression ?? this.landlordImpression,
      overallRating: overallRating ?? this.overallRating,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (nearestDoorDistanceMeters.present) {
      map['nearest_door_distance_meters'] = Variable<int>(
        nearestDoorDistanceMeters.value,
      );
    }
    if (fullAddressText.present) {
      map['full_address_text'] = Variable<String>(fullAddressText.value);
    }
    if (rentalType.present) {
      map['rental_type'] = Variable<String>(
        $ListingsTable.$converterrentalType.toSql(rentalType.value),
      );
    }
    if (landlordType.present) {
      map['landlord_type'] = Variable<String>(
        $ListingsTable.$converterlandlordType.toSql(landlordType.value),
      );
    }
    if (viewingStatus.present) {
      map['viewing_status'] = Variable<String>(
        $ListingsTable.$converterviewingStatus.toSql(viewingStatus.value),
      );
    }
    if (viewingDate.present) {
      map['viewing_date'] = Variable<DateTime>(viewingDate.value);
    }
    if (landlordName.present) {
      map['landlord_name'] = Variable<String>(landlordName.value);
    }
    if (landlordPhone.present) {
      map['landlord_phone'] = Variable<String>(landlordPhone.value);
    }
    if (landlordWechat.present) {
      map['landlord_wechat'] = Variable<String>(landlordWechat.value);
    }
    if (landlordContactNote.present) {
      map['landlord_contact_note'] = Variable<String>(
        landlordContactNote.value,
      );
    }
    if (buildingArea.present) {
      map['building_area'] = Variable<double>(buildingArea.value);
    }
    if (layoutRooms.present) {
      map['layout_rooms'] = Variable<int>(layoutRooms.value);
    }
    if (layoutHalls.present) {
      map['layout_halls'] = Variable<int>(layoutHalls.value);
    }
    if (layoutBathrooms.present) {
      map['layout_bathrooms'] = Variable<int>(layoutBathrooms.value);
    }
    if (floor.present) {
      map['floor'] = Variable<int>(floor.value);
    }
    if (totalFloors.present) {
      map['total_floors'] = Variable<int>(totalFloors.value);
    }
    if (hasElevator.present) {
      map['has_elevator'] = Variable<bool>(hasElevator.value);
    }
    if (orientation.present) {
      map['orientation'] = Variable<String>(
        $ListingsTable.$converterorientation.toSql(orientation.value),
      );
    }
    if (decorationLevel.present) {
      map['decoration_level'] = Variable<String>(
        $ListingsTable.$converterdecorationLevel.toSql(decorationLevel.value),
      );
    }
    if (balcony.present) {
      map['balcony'] = Variable<String>(
        $ListingsTable.$converterbalcony.toSql(balcony.value),
      );
    }
    if (kitchenType.present) {
      map['kitchen_type'] = Variable<String>(
        $ListingsTable.$converterkitchenType.toSql(kitchenType.value),
      );
    }
    if (bathroomCount.present) {
      map['bathroom_count'] = Variable<int>(bathroomCount.value);
    }
    if (bathroomType.present) {
      map['bathroom_type'] = Variable<String>(
        $ListingsTable.$converterbathroomType.toSql(bathroomType.value),
      );
    }
    if (bathroomWetDrySeparated.present) {
      map['bathroom_wet_dry_separated'] = Variable<bool>(
        bathroomWetDrySeparated.value,
      );
    }
    if (monthlyRent.present) {
      map['monthly_rent'] = Variable<double>(monthlyRent.value);
    }
    if (depositMonths.present) {
      map['deposit_months'] = Variable<int>(depositMonths.value);
    }
    if (paymentCycleMonths.present) {
      map['payment_cycle_months'] = Variable<int>(paymentCycleMonths.value);
    }
    if (waterBillingMethod.present) {
      map['water_billing_method'] = Variable<String>(
        $ListingsTable.$converterwaterBillingMethod.toSql(
          waterBillingMethod.value,
        ),
      );
    }
    if (waterUnitPrice.present) {
      map['water_unit_price'] = Variable<double>(waterUnitPrice.value);
    }
    if (waterMonthlyEstimate.present) {
      map['water_monthly_estimate'] = Variable<double>(
        waterMonthlyEstimate.value,
      );
    }
    if (electricityBillingMethod.present) {
      map['electricity_billing_method'] = Variable<String>(
        $ListingsTable.$converterelectricityBillingMethod.toSql(
          electricityBillingMethod.value,
        ),
      );
    }
    if (electricityUnitPrice.present) {
      map['electricity_unit_price'] = Variable<double>(
        electricityUnitPrice.value,
      );
    }
    if (electricityMonthlyEstimate.present) {
      map['electricity_monthly_estimate'] = Variable<double>(
        electricityMonthlyEstimate.value,
      );
    }
    if (agencyFeeType.present) {
      map['agency_fee_type'] = Variable<String>(
        $ListingsTable.$converteragencyFeeType.toSql(agencyFeeType.value),
      );
    }
    if (agencyFeeValue.present) {
      map['agency_fee_value'] = Variable<double>(agencyFeeValue.value);
    }
    if (minLeaseMonths.present) {
      map['min_lease_months'] = Variable<int>(minLeaseMonths.value);
    }
    if (availableFrom.present) {
      map['available_from'] = Variable<DateTime>(availableFrom.value);
    }
    if (daylightDayLevel.present) {
      map['daylight_day_level'] = Variable<int>(daylightDayLevel.value);
    }
    if (daylightDayLux.present) {
      map['daylight_day_lux'] = Variable<double>(daylightDayLux.value);
    }
    if (daylightDayNote.present) {
      map['daylight_day_note'] = Variable<String>(daylightDayNote.value);
    }
    if (daylightNightLevel.present) {
      map['daylight_night_level'] = Variable<int>(daylightNightLevel.value);
    }
    if (daylightNightLux.present) {
      map['daylight_night_lux'] = Variable<double>(daylightNightLux.value);
    }
    if (daylightNightNote.present) {
      map['daylight_night_note'] = Variable<String>(daylightNightNote.value);
    }
    if (noiseDayLevel.present) {
      map['noise_day_level'] = Variable<int>(noiseDayLevel.value);
    }
    if (noiseDayDb.present) {
      map['noise_day_db'] = Variable<double>(noiseDayDb.value);
    }
    if (noiseDayNote.present) {
      map['noise_day_note'] = Variable<String>(noiseDayNote.value);
    }
    if (noiseNightLevel.present) {
      map['noise_night_level'] = Variable<int>(noiseNightLevel.value);
    }
    if (noiseNightDb.present) {
      map['noise_night_db'] = Variable<double>(noiseNightDb.value);
    }
    if (noiseNightNote.present) {
      map['noise_night_note'] = Variable<String>(noiseNightNote.value);
    }
    if (hygieneLevel.present) {
      map['hygiene_level'] = Variable<int>(hygieneLevel.value);
    }
    if (hygieneNote.present) {
      map['hygiene_note'] = Variable<String>(hygieneNote.value);
    }
    if (waterPressureLevel.present) {
      map['water_pressure_level'] = Variable<int>(waterPressureLevel.value);
    }
    if (waterPressureNote.present) {
      map['water_pressure_note'] = Variable<String>(waterPressureNote.value);
    }
    if (drainageLevel.present) {
      map['drainage_level'] = Variable<int>(drainageLevel.value);
    }
    if (drainageNote.present) {
      map['drainage_note'] = Variable<String>(drainageNote.value);
    }
    if (landlordImpression.present) {
      map['landlord_impression'] = Variable<String>(landlordImpression.value);
    }
    if (overallRating.present) {
      map['overall_rating'] = Variable<int>(overallRating.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ListingsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('address: $address, ')
          ..write('longitude: $longitude, ')
          ..write('latitude: $latitude, ')
          ..write('nearestDoorDistanceMeters: $nearestDoorDistanceMeters, ')
          ..write('fullAddressText: $fullAddressText, ')
          ..write('rentalType: $rentalType, ')
          ..write('landlordType: $landlordType, ')
          ..write('viewingStatus: $viewingStatus, ')
          ..write('viewingDate: $viewingDate, ')
          ..write('landlordName: $landlordName, ')
          ..write('landlordPhone: $landlordPhone, ')
          ..write('landlordWechat: $landlordWechat, ')
          ..write('landlordContactNote: $landlordContactNote, ')
          ..write('buildingArea: $buildingArea, ')
          ..write('layoutRooms: $layoutRooms, ')
          ..write('layoutHalls: $layoutHalls, ')
          ..write('layoutBathrooms: $layoutBathrooms, ')
          ..write('floor: $floor, ')
          ..write('totalFloors: $totalFloors, ')
          ..write('hasElevator: $hasElevator, ')
          ..write('orientation: $orientation, ')
          ..write('decorationLevel: $decorationLevel, ')
          ..write('balcony: $balcony, ')
          ..write('kitchenType: $kitchenType, ')
          ..write('bathroomCount: $bathroomCount, ')
          ..write('bathroomType: $bathroomType, ')
          ..write('bathroomWetDrySeparated: $bathroomWetDrySeparated, ')
          ..write('monthlyRent: $monthlyRent, ')
          ..write('depositMonths: $depositMonths, ')
          ..write('paymentCycleMonths: $paymentCycleMonths, ')
          ..write('waterBillingMethod: $waterBillingMethod, ')
          ..write('waterUnitPrice: $waterUnitPrice, ')
          ..write('waterMonthlyEstimate: $waterMonthlyEstimate, ')
          ..write('electricityBillingMethod: $electricityBillingMethod, ')
          ..write('electricityUnitPrice: $electricityUnitPrice, ')
          ..write('electricityMonthlyEstimate: $electricityMonthlyEstimate, ')
          ..write('agencyFeeType: $agencyFeeType, ')
          ..write('agencyFeeValue: $agencyFeeValue, ')
          ..write('minLeaseMonths: $minLeaseMonths, ')
          ..write('availableFrom: $availableFrom, ')
          ..write('daylightDayLevel: $daylightDayLevel, ')
          ..write('daylightDayLux: $daylightDayLux, ')
          ..write('daylightDayNote: $daylightDayNote, ')
          ..write('daylightNightLevel: $daylightNightLevel, ')
          ..write('daylightNightLux: $daylightNightLux, ')
          ..write('daylightNightNote: $daylightNightNote, ')
          ..write('noiseDayLevel: $noiseDayLevel, ')
          ..write('noiseDayDb: $noiseDayDb, ')
          ..write('noiseDayNote: $noiseDayNote, ')
          ..write('noiseNightLevel: $noiseNightLevel, ')
          ..write('noiseNightDb: $noiseNightDb, ')
          ..write('noiseNightNote: $noiseNightNote, ')
          ..write('hygieneLevel: $hygieneLevel, ')
          ..write('hygieneNote: $hygieneNote, ')
          ..write('waterPressureLevel: $waterPressureLevel, ')
          ..write('waterPressureNote: $waterPressureNote, ')
          ..write('drainageLevel: $drainageLevel, ')
          ..write('drainageNote: $drainageNote, ')
          ..write('landlordImpression: $landlordImpression, ')
          ..write('overallRating: $overallRating')
          ..write(')'))
        .toString();
  }
}

class $ListingExtraFeesTable extends ListingExtraFees
    with TableInfo<$ListingExtraFeesTable, ListingExtraFee> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ListingExtraFeesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _listingIdMeta = const VerificationMeta(
    'listingId',
  );
  @override
  late final GeneratedColumn<int> listingId = GeneratedColumn<int>(
    'listing_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES listings (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
    'amount',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<FeePeriod?, String> period =
      GeneratedColumn<String>(
        'period',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<FeePeriod?>($ListingExtraFeesTable.$converterperiod);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    listingId,
    position,
    name,
    amount,
    period,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'listing_extra_fees';
  @override
  VerificationContext validateIntegrity(
    Insertable<ListingExtraFee> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('listing_id')) {
      context.handle(
        _listingIdMeta,
        listingId.isAcceptableOrUnknown(data['listing_id']!, _listingIdMeta),
      );
    } else if (isInserting) {
      context.missing(_listingIdMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ListingExtraFee map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ListingExtraFee(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      listingId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}listing_id'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}amount'],
      ),
      period: $ListingExtraFeesTable.$converterperiod.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}period'],
        ),
      ),
    );
  }

  @override
  $ListingExtraFeesTable createAlias(String alias) {
    return $ListingExtraFeesTable(attachedDatabase, alias);
  }

  static TypeConverter<FeePeriod?, String?> $converterperiod =
      feePeriodConverter;
}

class ListingExtraFee extends DataClass implements Insertable<ListingExtraFee> {
  final int id;
  final int listingId;
  final int position;
  final String name;
  final double? amount;
  final FeePeriod? period;
  const ListingExtraFee({
    required this.id,
    required this.listingId,
    required this.position,
    required this.name,
    this.amount,
    this.period,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['listing_id'] = Variable<int>(listingId);
    map['position'] = Variable<int>(position);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || amount != null) {
      map['amount'] = Variable<double>(amount);
    }
    if (!nullToAbsent || period != null) {
      map['period'] = Variable<String>(
        $ListingExtraFeesTable.$converterperiod.toSql(period),
      );
    }
    return map;
  }

  ListingExtraFeesCompanion toCompanion(bool nullToAbsent) {
    return ListingExtraFeesCompanion(
      id: Value(id),
      listingId: Value(listingId),
      position: Value(position),
      name: Value(name),
      amount: amount == null && nullToAbsent
          ? const Value.absent()
          : Value(amount),
      period: period == null && nullToAbsent
          ? const Value.absent()
          : Value(period),
    );
  }

  factory ListingExtraFee.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ListingExtraFee(
      id: serializer.fromJson<int>(json['id']),
      listingId: serializer.fromJson<int>(json['listingId']),
      position: serializer.fromJson<int>(json['position']),
      name: serializer.fromJson<String>(json['name']),
      amount: serializer.fromJson<double?>(json['amount']),
      period: serializer.fromJson<FeePeriod?>(json['period']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'listingId': serializer.toJson<int>(listingId),
      'position': serializer.toJson<int>(position),
      'name': serializer.toJson<String>(name),
      'amount': serializer.toJson<double?>(amount),
      'period': serializer.toJson<FeePeriod?>(period),
    };
  }

  ListingExtraFee copyWith({
    int? id,
    int? listingId,
    int? position,
    String? name,
    Value<double?> amount = const Value.absent(),
    Value<FeePeriod?> period = const Value.absent(),
  }) => ListingExtraFee(
    id: id ?? this.id,
    listingId: listingId ?? this.listingId,
    position: position ?? this.position,
    name: name ?? this.name,
    amount: amount.present ? amount.value : this.amount,
    period: period.present ? period.value : this.period,
  );
  ListingExtraFee copyWithCompanion(ListingExtraFeesCompanion data) {
    return ListingExtraFee(
      id: data.id.present ? data.id.value : this.id,
      listingId: data.listingId.present ? data.listingId.value : this.listingId,
      position: data.position.present ? data.position.value : this.position,
      name: data.name.present ? data.name.value : this.name,
      amount: data.amount.present ? data.amount.value : this.amount,
      period: data.period.present ? data.period.value : this.period,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ListingExtraFee(')
          ..write('id: $id, ')
          ..write('listingId: $listingId, ')
          ..write('position: $position, ')
          ..write('name: $name, ')
          ..write('amount: $amount, ')
          ..write('period: $period')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, listingId, position, name, amount, period);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ListingExtraFee &&
          other.id == this.id &&
          other.listingId == this.listingId &&
          other.position == this.position &&
          other.name == this.name &&
          other.amount == this.amount &&
          other.period == this.period);
}

class ListingExtraFeesCompanion extends UpdateCompanion<ListingExtraFee> {
  final Value<int> id;
  final Value<int> listingId;
  final Value<int> position;
  final Value<String> name;
  final Value<double?> amount;
  final Value<FeePeriod?> period;
  const ListingExtraFeesCompanion({
    this.id = const Value.absent(),
    this.listingId = const Value.absent(),
    this.position = const Value.absent(),
    this.name = const Value.absent(),
    this.amount = const Value.absent(),
    this.period = const Value.absent(),
  });
  ListingExtraFeesCompanion.insert({
    this.id = const Value.absent(),
    required int listingId,
    required int position,
    required String name,
    this.amount = const Value.absent(),
    this.period = const Value.absent(),
  }) : listingId = Value(listingId),
       position = Value(position),
       name = Value(name);
  static Insertable<ListingExtraFee> custom({
    Expression<int>? id,
    Expression<int>? listingId,
    Expression<int>? position,
    Expression<String>? name,
    Expression<double>? amount,
    Expression<String>? period,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (listingId != null) 'listing_id': listingId,
      if (position != null) 'position': position,
      if (name != null) 'name': name,
      if (amount != null) 'amount': amount,
      if (period != null) 'period': period,
    });
  }

  ListingExtraFeesCompanion copyWith({
    Value<int>? id,
    Value<int>? listingId,
    Value<int>? position,
    Value<String>? name,
    Value<double?>? amount,
    Value<FeePeriod?>? period,
  }) {
    return ListingExtraFeesCompanion(
      id: id ?? this.id,
      listingId: listingId ?? this.listingId,
      position: position ?? this.position,
      name: name ?? this.name,
      amount: amount ?? this.amount,
      period: period ?? this.period,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (listingId.present) {
      map['listing_id'] = Variable<int>(listingId.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (period.present) {
      map['period'] = Variable<String>(
        $ListingExtraFeesTable.$converterperiod.toSql(period.value),
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ListingExtraFeesCompanion(')
          ..write('id: $id, ')
          ..write('listingId: $listingId, ')
          ..write('position: $position, ')
          ..write('name: $name, ')
          ..write('amount: $amount, ')
          ..write('period: $period')
          ..write(')'))
        .toString();
  }
}

class $ListingSourcesTable extends ListingSources
    with TableInfo<$ListingSourcesTable, ListingSource> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ListingSourcesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _listingIdMeta = const VerificationMeta(
    'listingId',
  );
  @override
  late final GeneratedColumn<int> listingId = GeneratedColumn<int>(
    'listing_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES listings (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _platformMeta = const VerificationMeta(
    'platform',
  );
  @override
  late final GeneratedColumn<String> platform = GeneratedColumn<String>(
    'platform',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _linkOrNoteMeta = const VerificationMeta(
    'linkOrNote',
  );
  @override
  late final GeneratedColumn<String> linkOrNote = GeneratedColumn<String>(
    'link_or_note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    listingId,
    position,
    platform,
    linkOrNote,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'listing_sources';
  @override
  VerificationContext validateIntegrity(
    Insertable<ListingSource> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('listing_id')) {
      context.handle(
        _listingIdMeta,
        listingId.isAcceptableOrUnknown(data['listing_id']!, _listingIdMeta),
      );
    } else if (isInserting) {
      context.missing(_listingIdMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    if (data.containsKey('platform')) {
      context.handle(
        _platformMeta,
        platform.isAcceptableOrUnknown(data['platform']!, _platformMeta),
      );
    }
    if (data.containsKey('link_or_note')) {
      context.handle(
        _linkOrNoteMeta,
        linkOrNote.isAcceptableOrUnknown(
          data['link_or_note']!,
          _linkOrNoteMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ListingSource map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ListingSource(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      listingId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}listing_id'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      platform: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}platform'],
      ),
      linkOrNote: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}link_or_note'],
      ),
    );
  }

  @override
  $ListingSourcesTable createAlias(String alias) {
    return $ListingSourcesTable(attachedDatabase, alias);
  }
}

class ListingSource extends DataClass implements Insertable<ListingSource> {
  final int id;
  final int listingId;
  final int position;
  final String? platform;
  final String? linkOrNote;
  const ListingSource({
    required this.id,
    required this.listingId,
    required this.position,
    this.platform,
    this.linkOrNote,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['listing_id'] = Variable<int>(listingId);
    map['position'] = Variable<int>(position);
    if (!nullToAbsent || platform != null) {
      map['platform'] = Variable<String>(platform);
    }
    if (!nullToAbsent || linkOrNote != null) {
      map['link_or_note'] = Variable<String>(linkOrNote);
    }
    return map;
  }

  ListingSourcesCompanion toCompanion(bool nullToAbsent) {
    return ListingSourcesCompanion(
      id: Value(id),
      listingId: Value(listingId),
      position: Value(position),
      platform: platform == null && nullToAbsent
          ? const Value.absent()
          : Value(platform),
      linkOrNote: linkOrNote == null && nullToAbsent
          ? const Value.absent()
          : Value(linkOrNote),
    );
  }

  factory ListingSource.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ListingSource(
      id: serializer.fromJson<int>(json['id']),
      listingId: serializer.fromJson<int>(json['listingId']),
      position: serializer.fromJson<int>(json['position']),
      platform: serializer.fromJson<String?>(json['platform']),
      linkOrNote: serializer.fromJson<String?>(json['linkOrNote']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'listingId': serializer.toJson<int>(listingId),
      'position': serializer.toJson<int>(position),
      'platform': serializer.toJson<String?>(platform),
      'linkOrNote': serializer.toJson<String?>(linkOrNote),
    };
  }

  ListingSource copyWith({
    int? id,
    int? listingId,
    int? position,
    Value<String?> platform = const Value.absent(),
    Value<String?> linkOrNote = const Value.absent(),
  }) => ListingSource(
    id: id ?? this.id,
    listingId: listingId ?? this.listingId,
    position: position ?? this.position,
    platform: platform.present ? platform.value : this.platform,
    linkOrNote: linkOrNote.present ? linkOrNote.value : this.linkOrNote,
  );
  ListingSource copyWithCompanion(ListingSourcesCompanion data) {
    return ListingSource(
      id: data.id.present ? data.id.value : this.id,
      listingId: data.listingId.present ? data.listingId.value : this.listingId,
      position: data.position.present ? data.position.value : this.position,
      platform: data.platform.present ? data.platform.value : this.platform,
      linkOrNote: data.linkOrNote.present
          ? data.linkOrNote.value
          : this.linkOrNote,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ListingSource(')
          ..write('id: $id, ')
          ..write('listingId: $listingId, ')
          ..write('position: $position, ')
          ..write('platform: $platform, ')
          ..write('linkOrNote: $linkOrNote')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, listingId, position, platform, linkOrNote);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ListingSource &&
          other.id == this.id &&
          other.listingId == this.listingId &&
          other.position == this.position &&
          other.platform == this.platform &&
          other.linkOrNote == this.linkOrNote);
}

class ListingSourcesCompanion extends UpdateCompanion<ListingSource> {
  final Value<int> id;
  final Value<int> listingId;
  final Value<int> position;
  final Value<String?> platform;
  final Value<String?> linkOrNote;
  const ListingSourcesCompanion({
    this.id = const Value.absent(),
    this.listingId = const Value.absent(),
    this.position = const Value.absent(),
    this.platform = const Value.absent(),
    this.linkOrNote = const Value.absent(),
  });
  ListingSourcesCompanion.insert({
    this.id = const Value.absent(),
    required int listingId,
    required int position,
    this.platform = const Value.absent(),
    this.linkOrNote = const Value.absent(),
  }) : listingId = Value(listingId),
       position = Value(position);
  static Insertable<ListingSource> custom({
    Expression<int>? id,
    Expression<int>? listingId,
    Expression<int>? position,
    Expression<String>? platform,
    Expression<String>? linkOrNote,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (listingId != null) 'listing_id': listingId,
      if (position != null) 'position': position,
      if (platform != null) 'platform': platform,
      if (linkOrNote != null) 'link_or_note': linkOrNote,
    });
  }

  ListingSourcesCompanion copyWith({
    Value<int>? id,
    Value<int>? listingId,
    Value<int>? position,
    Value<String?>? platform,
    Value<String?>? linkOrNote,
  }) {
    return ListingSourcesCompanion(
      id: id ?? this.id,
      listingId: listingId ?? this.listingId,
      position: position ?? this.position,
      platform: platform ?? this.platform,
      linkOrNote: linkOrNote ?? this.linkOrNote,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (listingId.present) {
      map['listing_id'] = Variable<int>(listingId.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (platform.present) {
      map['platform'] = Variable<String>(platform.value);
    }
    if (linkOrNote.present) {
      map['link_or_note'] = Variable<String>(linkOrNote.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ListingSourcesCompanion(')
          ..write('id: $id, ')
          ..write('listingId: $listingId, ')
          ..write('position: $position, ')
          ..write('platform: $platform, ')
          ..write('linkOrNote: $linkOrNote')
          ..write(')'))
        .toString();
  }
}

class $ListingAppliancesTable extends ListingAppliances
    with TableInfo<$ListingAppliancesTable, ListingAppliance> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ListingAppliancesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _listingIdMeta = const VerificationMeta(
    'listingId',
  );
  @override
  late final GeneratedColumn<int> listingId = GeneratedColumn<int>(
    'listing_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES listings (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _quantityMeta = const VerificationMeta(
    'quantity',
  );
  @override
  late final GeneratedColumn<int> quantity = GeneratedColumn<int>(
    'quantity',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    listingId,
    position,
    name,
    quantity,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'listing_appliances';
  @override
  VerificationContext validateIntegrity(
    Insertable<ListingAppliance> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('listing_id')) {
      context.handle(
        _listingIdMeta,
        listingId.isAcceptableOrUnknown(data['listing_id']!, _listingIdMeta),
      );
    } else if (isInserting) {
      context.missing(_listingIdMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    } else if (isInserting) {
      context.missing(_quantityMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ListingAppliance map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ListingAppliance(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      listingId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}listing_id'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity'],
      )!,
    );
  }

  @override
  $ListingAppliancesTable createAlias(String alias) {
    return $ListingAppliancesTable(attachedDatabase, alias);
  }
}

class ListingAppliance extends DataClass
    implements Insertable<ListingAppliance> {
  final int id;
  final int listingId;
  final int position;
  final String name;
  final int quantity;
  const ListingAppliance({
    required this.id,
    required this.listingId,
    required this.position,
    required this.name,
    required this.quantity,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['listing_id'] = Variable<int>(listingId);
    map['position'] = Variable<int>(position);
    map['name'] = Variable<String>(name);
    map['quantity'] = Variable<int>(quantity);
    return map;
  }

  ListingAppliancesCompanion toCompanion(bool nullToAbsent) {
    return ListingAppliancesCompanion(
      id: Value(id),
      listingId: Value(listingId),
      position: Value(position),
      name: Value(name),
      quantity: Value(quantity),
    );
  }

  factory ListingAppliance.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ListingAppliance(
      id: serializer.fromJson<int>(json['id']),
      listingId: serializer.fromJson<int>(json['listingId']),
      position: serializer.fromJson<int>(json['position']),
      name: serializer.fromJson<String>(json['name']),
      quantity: serializer.fromJson<int>(json['quantity']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'listingId': serializer.toJson<int>(listingId),
      'position': serializer.toJson<int>(position),
      'name': serializer.toJson<String>(name),
      'quantity': serializer.toJson<int>(quantity),
    };
  }

  ListingAppliance copyWith({
    int? id,
    int? listingId,
    int? position,
    String? name,
    int? quantity,
  }) => ListingAppliance(
    id: id ?? this.id,
    listingId: listingId ?? this.listingId,
    position: position ?? this.position,
    name: name ?? this.name,
    quantity: quantity ?? this.quantity,
  );
  ListingAppliance copyWithCompanion(ListingAppliancesCompanion data) {
    return ListingAppliance(
      id: data.id.present ? data.id.value : this.id,
      listingId: data.listingId.present ? data.listingId.value : this.listingId,
      position: data.position.present ? data.position.value : this.position,
      name: data.name.present ? data.name.value : this.name,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ListingAppliance(')
          ..write('id: $id, ')
          ..write('listingId: $listingId, ')
          ..write('position: $position, ')
          ..write('name: $name, ')
          ..write('quantity: $quantity')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, listingId, position, name, quantity);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ListingAppliance &&
          other.id == this.id &&
          other.listingId == this.listingId &&
          other.position == this.position &&
          other.name == this.name &&
          other.quantity == this.quantity);
}

class ListingAppliancesCompanion extends UpdateCompanion<ListingAppliance> {
  final Value<int> id;
  final Value<int> listingId;
  final Value<int> position;
  final Value<String> name;
  final Value<int> quantity;
  const ListingAppliancesCompanion({
    this.id = const Value.absent(),
    this.listingId = const Value.absent(),
    this.position = const Value.absent(),
    this.name = const Value.absent(),
    this.quantity = const Value.absent(),
  });
  ListingAppliancesCompanion.insert({
    this.id = const Value.absent(),
    required int listingId,
    required int position,
    required String name,
    required int quantity,
  }) : listingId = Value(listingId),
       position = Value(position),
       name = Value(name),
       quantity = Value(quantity);
  static Insertable<ListingAppliance> custom({
    Expression<int>? id,
    Expression<int>? listingId,
    Expression<int>? position,
    Expression<String>? name,
    Expression<int>? quantity,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (listingId != null) 'listing_id': listingId,
      if (position != null) 'position': position,
      if (name != null) 'name': name,
      if (quantity != null) 'quantity': quantity,
    });
  }

  ListingAppliancesCompanion copyWith({
    Value<int>? id,
    Value<int>? listingId,
    Value<int>? position,
    Value<String>? name,
    Value<int>? quantity,
  }) {
    return ListingAppliancesCompanion(
      id: id ?? this.id,
      listingId: listingId ?? this.listingId,
      position: position ?? this.position,
      name: name ?? this.name,
      quantity: quantity ?? this.quantity,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (listingId.present) {
      map['listing_id'] = Variable<int>(listingId.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ListingAppliancesCompanion(')
          ..write('id: $id, ')
          ..write('listingId: $listingId, ')
          ..write('position: $position, ')
          ..write('name: $name, ')
          ..write('quantity: $quantity')
          ..write(')'))
        .toString();
  }
}

class $ListingProsTable extends ListingPros
    with TableInfo<$ListingProsTable, ListingPro> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ListingProsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _listingIdMeta = const VerificationMeta(
    'listingId',
  );
  @override
  late final GeneratedColumn<int> listingId = GeneratedColumn<int>(
    'listing_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES listings (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _contentMeta = const VerificationMeta(
    'content',
  );
  @override
  late final GeneratedColumn<String> content = GeneratedColumn<String>(
    'content',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, listingId, position, content];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'listing_pros';
  @override
  VerificationContext validateIntegrity(
    Insertable<ListingPro> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('listing_id')) {
      context.handle(
        _listingIdMeta,
        listingId.isAcceptableOrUnknown(data['listing_id']!, _listingIdMeta),
      );
    } else if (isInserting) {
      context.missing(_listingIdMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    if (data.containsKey('content')) {
      context.handle(
        _contentMeta,
        content.isAcceptableOrUnknown(data['content']!, _contentMeta),
      );
    } else if (isInserting) {
      context.missing(_contentMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ListingPro map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ListingPro(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      listingId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}listing_id'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      content: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content'],
      )!,
    );
  }

  @override
  $ListingProsTable createAlias(String alias) {
    return $ListingProsTable(attachedDatabase, alias);
  }
}

class ListingPro extends DataClass implements Insertable<ListingPro> {
  final int id;
  final int listingId;
  final int position;
  final String content;
  const ListingPro({
    required this.id,
    required this.listingId,
    required this.position,
    required this.content,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['listing_id'] = Variable<int>(listingId);
    map['position'] = Variable<int>(position);
    map['content'] = Variable<String>(content);
    return map;
  }

  ListingProsCompanion toCompanion(bool nullToAbsent) {
    return ListingProsCompanion(
      id: Value(id),
      listingId: Value(listingId),
      position: Value(position),
      content: Value(content),
    );
  }

  factory ListingPro.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ListingPro(
      id: serializer.fromJson<int>(json['id']),
      listingId: serializer.fromJson<int>(json['listingId']),
      position: serializer.fromJson<int>(json['position']),
      content: serializer.fromJson<String>(json['content']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'listingId': serializer.toJson<int>(listingId),
      'position': serializer.toJson<int>(position),
      'content': serializer.toJson<String>(content),
    };
  }

  ListingPro copyWith({
    int? id,
    int? listingId,
    int? position,
    String? content,
  }) => ListingPro(
    id: id ?? this.id,
    listingId: listingId ?? this.listingId,
    position: position ?? this.position,
    content: content ?? this.content,
  );
  ListingPro copyWithCompanion(ListingProsCompanion data) {
    return ListingPro(
      id: data.id.present ? data.id.value : this.id,
      listingId: data.listingId.present ? data.listingId.value : this.listingId,
      position: data.position.present ? data.position.value : this.position,
      content: data.content.present ? data.content.value : this.content,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ListingPro(')
          ..write('id: $id, ')
          ..write('listingId: $listingId, ')
          ..write('position: $position, ')
          ..write('content: $content')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, listingId, position, content);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ListingPro &&
          other.id == this.id &&
          other.listingId == this.listingId &&
          other.position == this.position &&
          other.content == this.content);
}

class ListingProsCompanion extends UpdateCompanion<ListingPro> {
  final Value<int> id;
  final Value<int> listingId;
  final Value<int> position;
  final Value<String> content;
  const ListingProsCompanion({
    this.id = const Value.absent(),
    this.listingId = const Value.absent(),
    this.position = const Value.absent(),
    this.content = const Value.absent(),
  });
  ListingProsCompanion.insert({
    this.id = const Value.absent(),
    required int listingId,
    required int position,
    required String content,
  }) : listingId = Value(listingId),
       position = Value(position),
       content = Value(content);
  static Insertable<ListingPro> custom({
    Expression<int>? id,
    Expression<int>? listingId,
    Expression<int>? position,
    Expression<String>? content,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (listingId != null) 'listing_id': listingId,
      if (position != null) 'position': position,
      if (content != null) 'content': content,
    });
  }

  ListingProsCompanion copyWith({
    Value<int>? id,
    Value<int>? listingId,
    Value<int>? position,
    Value<String>? content,
  }) {
    return ListingProsCompanion(
      id: id ?? this.id,
      listingId: listingId ?? this.listingId,
      position: position ?? this.position,
      content: content ?? this.content,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (listingId.present) {
      map['listing_id'] = Variable<int>(listingId.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ListingProsCompanion(')
          ..write('id: $id, ')
          ..write('listingId: $listingId, ')
          ..write('position: $position, ')
          ..write('content: $content')
          ..write(')'))
        .toString();
  }
}

class $ListingConsTable extends ListingCons
    with TableInfo<$ListingConsTable, ListingCon> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ListingConsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _listingIdMeta = const VerificationMeta(
    'listingId',
  );
  @override
  late final GeneratedColumn<int> listingId = GeneratedColumn<int>(
    'listing_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES listings (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _contentMeta = const VerificationMeta(
    'content',
  );
  @override
  late final GeneratedColumn<String> content = GeneratedColumn<String>(
    'content',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, listingId, position, content];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'listing_cons';
  @override
  VerificationContext validateIntegrity(
    Insertable<ListingCon> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('listing_id')) {
      context.handle(
        _listingIdMeta,
        listingId.isAcceptableOrUnknown(data['listing_id']!, _listingIdMeta),
      );
    } else if (isInserting) {
      context.missing(_listingIdMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    if (data.containsKey('content')) {
      context.handle(
        _contentMeta,
        content.isAcceptableOrUnknown(data['content']!, _contentMeta),
      );
    } else if (isInserting) {
      context.missing(_contentMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ListingCon map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ListingCon(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      listingId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}listing_id'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      content: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content'],
      )!,
    );
  }

  @override
  $ListingConsTable createAlias(String alias) {
    return $ListingConsTable(attachedDatabase, alias);
  }
}

class ListingCon extends DataClass implements Insertable<ListingCon> {
  final int id;
  final int listingId;
  final int position;
  final String content;
  const ListingCon({
    required this.id,
    required this.listingId,
    required this.position,
    required this.content,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['listing_id'] = Variable<int>(listingId);
    map['position'] = Variable<int>(position);
    map['content'] = Variable<String>(content);
    return map;
  }

  ListingConsCompanion toCompanion(bool nullToAbsent) {
    return ListingConsCompanion(
      id: Value(id),
      listingId: Value(listingId),
      position: Value(position),
      content: Value(content),
    );
  }

  factory ListingCon.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ListingCon(
      id: serializer.fromJson<int>(json['id']),
      listingId: serializer.fromJson<int>(json['listingId']),
      position: serializer.fromJson<int>(json['position']),
      content: serializer.fromJson<String>(json['content']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'listingId': serializer.toJson<int>(listingId),
      'position': serializer.toJson<int>(position),
      'content': serializer.toJson<String>(content),
    };
  }

  ListingCon copyWith({
    int? id,
    int? listingId,
    int? position,
    String? content,
  }) => ListingCon(
    id: id ?? this.id,
    listingId: listingId ?? this.listingId,
    position: position ?? this.position,
    content: content ?? this.content,
  );
  ListingCon copyWithCompanion(ListingConsCompanion data) {
    return ListingCon(
      id: data.id.present ? data.id.value : this.id,
      listingId: data.listingId.present ? data.listingId.value : this.listingId,
      position: data.position.present ? data.position.value : this.position,
      content: data.content.present ? data.content.value : this.content,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ListingCon(')
          ..write('id: $id, ')
          ..write('listingId: $listingId, ')
          ..write('position: $position, ')
          ..write('content: $content')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, listingId, position, content);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ListingCon &&
          other.id == this.id &&
          other.listingId == this.listingId &&
          other.position == this.position &&
          other.content == this.content);
}

class ListingConsCompanion extends UpdateCompanion<ListingCon> {
  final Value<int> id;
  final Value<int> listingId;
  final Value<int> position;
  final Value<String> content;
  const ListingConsCompanion({
    this.id = const Value.absent(),
    this.listingId = const Value.absent(),
    this.position = const Value.absent(),
    this.content = const Value.absent(),
  });
  ListingConsCompanion.insert({
    this.id = const Value.absent(),
    required int listingId,
    required int position,
    required String content,
  }) : listingId = Value(listingId),
       position = Value(position),
       content = Value(content);
  static Insertable<ListingCon> custom({
    Expression<int>? id,
    Expression<int>? listingId,
    Expression<int>? position,
    Expression<String>? content,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (listingId != null) 'listing_id': listingId,
      if (position != null) 'position': position,
      if (content != null) 'content': content,
    });
  }

  ListingConsCompanion copyWith({
    Value<int>? id,
    Value<int>? listingId,
    Value<int>? position,
    Value<String>? content,
  }) {
    return ListingConsCompanion(
      id: id ?? this.id,
      listingId: listingId ?? this.listingId,
      position: position ?? this.position,
      content: content ?? this.content,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (listingId.present) {
      map['listing_id'] = Variable<int>(listingId.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ListingConsCompanion(')
          ..write('id: $id, ')
          ..write('listingId: $listingId, ')
          ..write('position: $position, ')
          ..write('content: $content')
          ..write(')'))
        .toString();
  }
}

class $MediaItemsTable extends MediaItems
    with TableInfo<$MediaItemsTable, MediaItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MediaItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _listingIdMeta = const VerificationMeta(
    'listingId',
  );
  @override
  late final GeneratedColumn<int> listingId = GeneratedColumn<int>(
    'listing_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES listings (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<MediaKind, String> kind =
      GeneratedColumn<String>(
        'kind',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<MediaKind>($MediaItemsTable.$converterkind);
  static const VerificationMeta _relativePathMeta = const VerificationMeta(
    'relativePath',
  );
  @override
  late final GeneratedColumn<String> relativePath = GeneratedColumn<String>(
    'relative_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _thumbnailRelativePathMeta =
      const VerificationMeta('thumbnailRelativePath');
  @override
  late final GeneratedColumn<String> thumbnailRelativePath =
      GeneratedColumn<String>(
        'thumbnail_relative_path',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _isCoverMeta = const VerificationMeta(
    'isCover',
  );
  @override
  late final GeneratedColumn<bool> isCover = GeneratedColumn<bool>(
    'is_cover',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_cover" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<SpaceTag>?, String>
  spaceTags = GeneratedColumn<String>(
    'space_tags',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<List<SpaceTag>?>($MediaItemsTable.$converterspaceTags);
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    listingId,
    position,
    kind,
    relativePath,
    thumbnailRelativePath,
    isCover,
    spaceTags,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'media_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<MediaItem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('listing_id')) {
      context.handle(
        _listingIdMeta,
        listingId.isAcceptableOrUnknown(data['listing_id']!, _listingIdMeta),
      );
    } else if (isInserting) {
      context.missing(_listingIdMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    if (data.containsKey('relative_path')) {
      context.handle(
        _relativePathMeta,
        relativePath.isAcceptableOrUnknown(
          data['relative_path']!,
          _relativePathMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_relativePathMeta);
    }
    if (data.containsKey('thumbnail_relative_path')) {
      context.handle(
        _thumbnailRelativePathMeta,
        thumbnailRelativePath.isAcceptableOrUnknown(
          data['thumbnail_relative_path']!,
          _thumbnailRelativePathMeta,
        ),
      );
    }
    if (data.containsKey('is_cover')) {
      context.handle(
        _isCoverMeta,
        isCover.isAcceptableOrUnknown(data['is_cover']!, _isCoverMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MediaItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MediaItem(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      listingId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}listing_id'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      kind: $MediaItemsTable.$converterkind.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}kind'],
        )!,
      ),
      relativePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}relative_path'],
      )!,
      thumbnailRelativePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}thumbnail_relative_path'],
      ),
      isCover: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_cover'],
      )!,
      spaceTags: $MediaItemsTable.$converterspaceTags.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}space_tags'],
        ),
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $MediaItemsTable createAlias(String alias) {
    return $MediaItemsTable(attachedDatabase, alias);
  }

  static TypeConverter<MediaKind, String> $converterkind =
      const MediaKindConverter();
  static TypeConverter<List<SpaceTag>?, String?> $converterspaceTags =
      spaceTagsConverter;
}

class MediaItem extends DataClass implements Insertable<MediaItem> {
  final int id;
  final int listingId;
  final int position;
  final MediaKind kind;
  final String relativePath;
  final String? thumbnailRelativePath;
  final bool isCover;
  final List<SpaceTag>? spaceTags;
  final DateTime createdAt;
  const MediaItem({
    required this.id,
    required this.listingId,
    required this.position,
    required this.kind,
    required this.relativePath,
    this.thumbnailRelativePath,
    required this.isCover,
    this.spaceTags,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['listing_id'] = Variable<int>(listingId);
    map['position'] = Variable<int>(position);
    {
      map['kind'] = Variable<String>(
        $MediaItemsTable.$converterkind.toSql(kind),
      );
    }
    map['relative_path'] = Variable<String>(relativePath);
    if (!nullToAbsent || thumbnailRelativePath != null) {
      map['thumbnail_relative_path'] = Variable<String>(thumbnailRelativePath);
    }
    map['is_cover'] = Variable<bool>(isCover);
    if (!nullToAbsent || spaceTags != null) {
      map['space_tags'] = Variable<String>(
        $MediaItemsTable.$converterspaceTags.toSql(spaceTags),
      );
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  MediaItemsCompanion toCompanion(bool nullToAbsent) {
    return MediaItemsCompanion(
      id: Value(id),
      listingId: Value(listingId),
      position: Value(position),
      kind: Value(kind),
      relativePath: Value(relativePath),
      thumbnailRelativePath: thumbnailRelativePath == null && nullToAbsent
          ? const Value.absent()
          : Value(thumbnailRelativePath),
      isCover: Value(isCover),
      spaceTags: spaceTags == null && nullToAbsent
          ? const Value.absent()
          : Value(spaceTags),
      createdAt: Value(createdAt),
    );
  }

  factory MediaItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MediaItem(
      id: serializer.fromJson<int>(json['id']),
      listingId: serializer.fromJson<int>(json['listingId']),
      position: serializer.fromJson<int>(json['position']),
      kind: serializer.fromJson<MediaKind>(json['kind']),
      relativePath: serializer.fromJson<String>(json['relativePath']),
      thumbnailRelativePath: serializer.fromJson<String?>(
        json['thumbnailRelativePath'],
      ),
      isCover: serializer.fromJson<bool>(json['isCover']),
      spaceTags: serializer.fromJson<List<SpaceTag>?>(json['spaceTags']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'listingId': serializer.toJson<int>(listingId),
      'position': serializer.toJson<int>(position),
      'kind': serializer.toJson<MediaKind>(kind),
      'relativePath': serializer.toJson<String>(relativePath),
      'thumbnailRelativePath': serializer.toJson<String?>(
        thumbnailRelativePath,
      ),
      'isCover': serializer.toJson<bool>(isCover),
      'spaceTags': serializer.toJson<List<SpaceTag>?>(spaceTags),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  MediaItem copyWith({
    int? id,
    int? listingId,
    int? position,
    MediaKind? kind,
    String? relativePath,
    Value<String?> thumbnailRelativePath = const Value.absent(),
    bool? isCover,
    Value<List<SpaceTag>?> spaceTags = const Value.absent(),
    DateTime? createdAt,
  }) => MediaItem(
    id: id ?? this.id,
    listingId: listingId ?? this.listingId,
    position: position ?? this.position,
    kind: kind ?? this.kind,
    relativePath: relativePath ?? this.relativePath,
    thumbnailRelativePath: thumbnailRelativePath.present
        ? thumbnailRelativePath.value
        : this.thumbnailRelativePath,
    isCover: isCover ?? this.isCover,
    spaceTags: spaceTags.present ? spaceTags.value : this.spaceTags,
    createdAt: createdAt ?? this.createdAt,
  );
  MediaItem copyWithCompanion(MediaItemsCompanion data) {
    return MediaItem(
      id: data.id.present ? data.id.value : this.id,
      listingId: data.listingId.present ? data.listingId.value : this.listingId,
      position: data.position.present ? data.position.value : this.position,
      kind: data.kind.present ? data.kind.value : this.kind,
      relativePath: data.relativePath.present
          ? data.relativePath.value
          : this.relativePath,
      thumbnailRelativePath: data.thumbnailRelativePath.present
          ? data.thumbnailRelativePath.value
          : this.thumbnailRelativePath,
      isCover: data.isCover.present ? data.isCover.value : this.isCover,
      spaceTags: data.spaceTags.present ? data.spaceTags.value : this.spaceTags,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MediaItem(')
          ..write('id: $id, ')
          ..write('listingId: $listingId, ')
          ..write('position: $position, ')
          ..write('kind: $kind, ')
          ..write('relativePath: $relativePath, ')
          ..write('thumbnailRelativePath: $thumbnailRelativePath, ')
          ..write('isCover: $isCover, ')
          ..write('spaceTags: $spaceTags, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    listingId,
    position,
    kind,
    relativePath,
    thumbnailRelativePath,
    isCover,
    spaceTags,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MediaItem &&
          other.id == this.id &&
          other.listingId == this.listingId &&
          other.position == this.position &&
          other.kind == this.kind &&
          other.relativePath == this.relativePath &&
          other.thumbnailRelativePath == this.thumbnailRelativePath &&
          other.isCover == this.isCover &&
          other.spaceTags == this.spaceTags &&
          other.createdAt == this.createdAt);
}

class MediaItemsCompanion extends UpdateCompanion<MediaItem> {
  final Value<int> id;
  final Value<int> listingId;
  final Value<int> position;
  final Value<MediaKind> kind;
  final Value<String> relativePath;
  final Value<String?> thumbnailRelativePath;
  final Value<bool> isCover;
  final Value<List<SpaceTag>?> spaceTags;
  final Value<DateTime> createdAt;
  const MediaItemsCompanion({
    this.id = const Value.absent(),
    this.listingId = const Value.absent(),
    this.position = const Value.absent(),
    this.kind = const Value.absent(),
    this.relativePath = const Value.absent(),
    this.thumbnailRelativePath = const Value.absent(),
    this.isCover = const Value.absent(),
    this.spaceTags = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  MediaItemsCompanion.insert({
    this.id = const Value.absent(),
    required int listingId,
    required int position,
    required MediaKind kind,
    required String relativePath,
    this.thumbnailRelativePath = const Value.absent(),
    this.isCover = const Value.absent(),
    this.spaceTags = const Value.absent(),
    required DateTime createdAt,
  }) : listingId = Value(listingId),
       position = Value(position),
       kind = Value(kind),
       relativePath = Value(relativePath),
       createdAt = Value(createdAt);
  static Insertable<MediaItem> custom({
    Expression<int>? id,
    Expression<int>? listingId,
    Expression<int>? position,
    Expression<String>? kind,
    Expression<String>? relativePath,
    Expression<String>? thumbnailRelativePath,
    Expression<bool>? isCover,
    Expression<String>? spaceTags,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (listingId != null) 'listing_id': listingId,
      if (position != null) 'position': position,
      if (kind != null) 'kind': kind,
      if (relativePath != null) 'relative_path': relativePath,
      if (thumbnailRelativePath != null)
        'thumbnail_relative_path': thumbnailRelativePath,
      if (isCover != null) 'is_cover': isCover,
      if (spaceTags != null) 'space_tags': spaceTags,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  MediaItemsCompanion copyWith({
    Value<int>? id,
    Value<int>? listingId,
    Value<int>? position,
    Value<MediaKind>? kind,
    Value<String>? relativePath,
    Value<String?>? thumbnailRelativePath,
    Value<bool>? isCover,
    Value<List<SpaceTag>?>? spaceTags,
    Value<DateTime>? createdAt,
  }) {
    return MediaItemsCompanion(
      id: id ?? this.id,
      listingId: listingId ?? this.listingId,
      position: position ?? this.position,
      kind: kind ?? this.kind,
      relativePath: relativePath ?? this.relativePath,
      thumbnailRelativePath:
          thumbnailRelativePath ?? this.thumbnailRelativePath,
      isCover: isCover ?? this.isCover,
      spaceTags: spaceTags ?? this.spaceTags,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (listingId.present) {
      map['listing_id'] = Variable<int>(listingId.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(
        $MediaItemsTable.$converterkind.toSql(kind.value),
      );
    }
    if (relativePath.present) {
      map['relative_path'] = Variable<String>(relativePath.value);
    }
    if (thumbnailRelativePath.present) {
      map['thumbnail_relative_path'] = Variable<String>(
        thumbnailRelativePath.value,
      );
    }
    if (isCover.present) {
      map['is_cover'] = Variable<bool>(isCover.value);
    }
    if (spaceTags.present) {
      map['space_tags'] = Variable<String>(
        $MediaItemsTable.$converterspaceTags.toSql(spaceTags.value),
      );
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MediaItemsCompanion(')
          ..write('id: $id, ')
          ..write('listingId: $listingId, ')
          ..write('position: $position, ')
          ..write('kind: $kind, ')
          ..write('relativePath: $relativePath, ')
          ..write('thumbnailRelativePath: $thumbnailRelativePath, ')
          ..write('isCover: $isCover, ')
          ..write('spaceTags: $spaceTags, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $GroupsTable extends Groups with TableInfo<$GroupsTable, Group> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GroupsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'groups';
  @override
  VerificationContext validateIntegrity(
    Insertable<Group> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Group map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Group(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $GroupsTable createAlias(String alias) {
    return $GroupsTable(attachedDatabase, alias);
  }
}

class Group extends DataClass implements Insertable<Group> {
  final int id;
  final String name;
  final DateTime createdAt;
  const Group({required this.id, required this.name, required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  GroupsCompanion toCompanion(bool nullToAbsent) {
    return GroupsCompanion(
      id: Value(id),
      name: Value(name),
      createdAt: Value(createdAt),
    );
  }

  factory Group.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Group(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Group copyWith({int? id, String? name, DateTime? createdAt}) => Group(
    id: id ?? this.id,
    name: name ?? this.name,
    createdAt: createdAt ?? this.createdAt,
  );
  Group copyWithCompanion(GroupsCompanion data) {
    return Group(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Group(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Group &&
          other.id == this.id &&
          other.name == this.name &&
          other.createdAt == this.createdAt);
}

class GroupsCompanion extends UpdateCompanion<Group> {
  final Value<int> id;
  final Value<String> name;
  final Value<DateTime> createdAt;
  const GroupsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  GroupsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required DateTime createdAt,
  }) : name = Value(name),
       createdAt = Value(createdAt);
  static Insertable<Group> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  GroupsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<DateTime>? createdAt,
  }) {
    return GroupsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GroupsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $ListingGroupsTable extends ListingGroups
    with TableInfo<$ListingGroupsTable, ListingGroup> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ListingGroupsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _listingIdMeta = const VerificationMeta(
    'listingId',
  );
  @override
  late final GeneratedColumn<int> listingId = GeneratedColumn<int>(
    'listing_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES listings (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _groupIdMeta = const VerificationMeta(
    'groupId',
  );
  @override
  late final GeneratedColumn<int> groupId = GeneratedColumn<int>(
    'group_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES "groups" (id) ON DELETE CASCADE',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [id, listingId, groupId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'listing_groups';
  @override
  VerificationContext validateIntegrity(
    Insertable<ListingGroup> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('listing_id')) {
      context.handle(
        _listingIdMeta,
        listingId.isAcceptableOrUnknown(data['listing_id']!, _listingIdMeta),
      );
    } else if (isInserting) {
      context.missing(_listingIdMeta);
    }
    if (data.containsKey('group_id')) {
      context.handle(
        _groupIdMeta,
        groupId.isAcceptableOrUnknown(data['group_id']!, _groupIdMeta),
      );
    } else if (isInserting) {
      context.missing(_groupIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {listingId, groupId},
  ];
  @override
  ListingGroup map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ListingGroup(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      listingId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}listing_id'],
      )!,
      groupId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}group_id'],
      )!,
    );
  }

  @override
  $ListingGroupsTable createAlias(String alias) {
    return $ListingGroupsTable(attachedDatabase, alias);
  }
}

class ListingGroup extends DataClass implements Insertable<ListingGroup> {
  final int id;
  final int listingId;
  final int groupId;
  const ListingGroup({
    required this.id,
    required this.listingId,
    required this.groupId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['listing_id'] = Variable<int>(listingId);
    map['group_id'] = Variable<int>(groupId);
    return map;
  }

  ListingGroupsCompanion toCompanion(bool nullToAbsent) {
    return ListingGroupsCompanion(
      id: Value(id),
      listingId: Value(listingId),
      groupId: Value(groupId),
    );
  }

  factory ListingGroup.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ListingGroup(
      id: serializer.fromJson<int>(json['id']),
      listingId: serializer.fromJson<int>(json['listingId']),
      groupId: serializer.fromJson<int>(json['groupId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'listingId': serializer.toJson<int>(listingId),
      'groupId': serializer.toJson<int>(groupId),
    };
  }

  ListingGroup copyWith({int? id, int? listingId, int? groupId}) =>
      ListingGroup(
        id: id ?? this.id,
        listingId: listingId ?? this.listingId,
        groupId: groupId ?? this.groupId,
      );
  ListingGroup copyWithCompanion(ListingGroupsCompanion data) {
    return ListingGroup(
      id: data.id.present ? data.id.value : this.id,
      listingId: data.listingId.present ? data.listingId.value : this.listingId,
      groupId: data.groupId.present ? data.groupId.value : this.groupId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ListingGroup(')
          ..write('id: $id, ')
          ..write('listingId: $listingId, ')
          ..write('groupId: $groupId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, listingId, groupId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ListingGroup &&
          other.id == this.id &&
          other.listingId == this.listingId &&
          other.groupId == this.groupId);
}

class ListingGroupsCompanion extends UpdateCompanion<ListingGroup> {
  final Value<int> id;
  final Value<int> listingId;
  final Value<int> groupId;
  const ListingGroupsCompanion({
    this.id = const Value.absent(),
    this.listingId = const Value.absent(),
    this.groupId = const Value.absent(),
  });
  ListingGroupsCompanion.insert({
    this.id = const Value.absent(),
    required int listingId,
    required int groupId,
  }) : listingId = Value(listingId),
       groupId = Value(groupId);
  static Insertable<ListingGroup> custom({
    Expression<int>? id,
    Expression<int>? listingId,
    Expression<int>? groupId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (listingId != null) 'listing_id': listingId,
      if (groupId != null) 'group_id': groupId,
    });
  }

  ListingGroupsCompanion copyWith({
    Value<int>? id,
    Value<int>? listingId,
    Value<int>? groupId,
  }) {
    return ListingGroupsCompanion(
      id: id ?? this.id,
      listingId: listingId ?? this.listingId,
      groupId: groupId ?? this.groupId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (listingId.present) {
      map['listing_id'] = Variable<int>(listingId.value);
    }
    if (groupId.present) {
      map['group_id'] = Variable<int>(groupId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ListingGroupsCompanion(')
          ..write('id: $id, ')
          ..write('listingId: $listingId, ')
          ..write('groupId: $groupId')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ListingsTable listings = $ListingsTable(this);
  late final $ListingExtraFeesTable listingExtraFees = $ListingExtraFeesTable(
    this,
  );
  late final $ListingSourcesTable listingSources = $ListingSourcesTable(this);
  late final $ListingAppliancesTable listingAppliances =
      $ListingAppliancesTable(this);
  late final $ListingProsTable listingPros = $ListingProsTable(this);
  late final $ListingConsTable listingCons = $ListingConsTable(this);
  late final $MediaItemsTable mediaItems = $MediaItemsTable(this);
  late final $GroupsTable groups = $GroupsTable(this);
  late final $ListingGroupsTable listingGroups = $ListingGroupsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    listings,
    listingExtraFees,
    listingSources,
    listingAppliances,
    listingPros,
    listingCons,
    mediaItems,
    groups,
    listingGroups,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'listings',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('listing_extra_fees', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'listings',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('listing_sources', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'listings',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('listing_appliances', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'listings',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('listing_pros', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'listings',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('listing_cons', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'listings',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('media_items', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'listings',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('listing_groups', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'groups',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('listing_groups', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$ListingsTableCreateCompanionBuilder = ListingsCompanion Function({
  Value<int> id,
  required String name,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<String?> address,
  Value<double?> longitude,
  Value<double?> latitude,
  Value<int?> nearestDoorDistanceMeters,
  Value<String?> fullAddressText,
  Value<RentalType?> rentalType,
  Value<LandlordType?> landlordType,
  required ViewingStatus viewingStatus,
  Value<DateTime?> viewingDate,
  Value<String?> landlordName,
  Value<String?> landlordPhone,
  Value<String?> landlordWechat,
  Value<String?> landlordContactNote,
  Value<double?> buildingArea,
  Value<int?> layoutRooms,
  Value<int?> layoutHalls,
  Value<int?> layoutBathrooms,
  Value<int?> floor,
  Value<int?> totalFloors,
  Value<bool?> hasElevator,
  Value<Orientation?> orientation,
  Value<DecorationLevel?> decorationLevel,
  Value<Balcony?> balcony,
  Value<KitchenType?> kitchenType,
  Value<int?> bathroomCount,
  Value<BathroomType?> bathroomType,
  Value<bool?> bathroomWetDrySeparated,
  Value<double?> monthlyRent,
  Value<int?> depositMonths,
  Value<int?> paymentCycleMonths,
  Value<BillingMethod?> waterBillingMethod,
  Value<double?> waterUnitPrice,
  Value<double?> waterMonthlyEstimate,
  Value<BillingMethod?> electricityBillingMethod,
  Value<double?> electricityUnitPrice,
  Value<double?> electricityMonthlyEstimate,
  Value<AgencyFeeType?> agencyFeeType,
  Value<double?> agencyFeeValue,
  Value<int?> minLeaseMonths,
  Value<DateTime?> availableFrom,
  Value<int?> daylightDayLevel,
  Value<double?> daylightDayLux,
  Value<String?> daylightDayNote,
  Value<int?> daylightNightLevel,
  Value<double?> daylightNightLux,
  Value<String?> daylightNightNote,
  Value<int?> noiseDayLevel,
  Value<double?> noiseDayDb,
  Value<String?> noiseDayNote,
  Value<int?> noiseNightLevel,
  Value<double?> noiseNightDb,
  Value<String?> noiseNightNote,
  Value<int?> hygieneLevel,
  Value<String?> hygieneNote,
  Value<int?> waterPressureLevel,
  Value<String?> waterPressureNote,
  Value<int?> drainageLevel,
  Value<String?> drainageNote,
  Value<String?> landlordImpression,
  Value<int?> overallRating,
});
typedef $$ListingsTableUpdateCompanionBuilder = ListingsCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<String?> address,
  Value<double?> longitude,
  Value<double?> latitude,
  Value<int?> nearestDoorDistanceMeters,
  Value<String?> fullAddressText,
  Value<RentalType?> rentalType,
  Value<LandlordType?> landlordType,
  Value<ViewingStatus> viewingStatus,
  Value<DateTime?> viewingDate,
  Value<String?> landlordName,
  Value<String?> landlordPhone,
  Value<String?> landlordWechat,
  Value<String?> landlordContactNote,
  Value<double?> buildingArea,
  Value<int?> layoutRooms,
  Value<int?> layoutHalls,
  Value<int?> layoutBathrooms,
  Value<int?> floor,
  Value<int?> totalFloors,
  Value<bool?> hasElevator,
  Value<Orientation?> orientation,
  Value<DecorationLevel?> decorationLevel,
  Value<Balcony?> balcony,
  Value<KitchenType?> kitchenType,
  Value<int?> bathroomCount,
  Value<BathroomType?> bathroomType,
  Value<bool?> bathroomWetDrySeparated,
  Value<double?> monthlyRent,
  Value<int?> depositMonths,
  Value<int?> paymentCycleMonths,
  Value<BillingMethod?> waterBillingMethod,
  Value<double?> waterUnitPrice,
  Value<double?> waterMonthlyEstimate,
  Value<BillingMethod?> electricityBillingMethod,
  Value<double?> electricityUnitPrice,
  Value<double?> electricityMonthlyEstimate,
  Value<AgencyFeeType?> agencyFeeType,
  Value<double?> agencyFeeValue,
  Value<int?> minLeaseMonths,
  Value<DateTime?> availableFrom,
  Value<int?> daylightDayLevel,
  Value<double?> daylightDayLux,
  Value<String?> daylightDayNote,
  Value<int?> daylightNightLevel,
  Value<double?> daylightNightLux,
  Value<String?> daylightNightNote,
  Value<int?> noiseDayLevel,
  Value<double?> noiseDayDb,
  Value<String?> noiseDayNote,
  Value<int?> noiseNightLevel,
  Value<double?> noiseNightDb,
  Value<String?> noiseNightNote,
  Value<int?> hygieneLevel,
  Value<String?> hygieneNote,
  Value<int?> waterPressureLevel,
  Value<String?> waterPressureNote,
  Value<int?> drainageLevel,
  Value<String?> drainageNote,
  Value<String?> landlordImpression,
  Value<int?> overallRating,
});

final class $$ListingsTableReferences
    extends BaseReferences<_$AppDatabase, $ListingsTable, Listing> {
  $$ListingsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$ListingExtraFeesTable, List<ListingExtraFee>>
  _listingExtraFeesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.listingExtraFees,
    aliasName: 'listings__id__listing_extra_fees__listing_id',
  );

  $$ListingExtraFeesTableProcessedTableManager get listingExtraFeesRefs {
    final manager = $$ListingExtraFeesTableTableManager(
      $_db,
      $_db.listingExtraFees,
    ).filter((f) => f.listingId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _listingExtraFeesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ListingSourcesTable, List<ListingSource>>
  _listingSourcesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.listingSources,
    aliasName: 'listings__id__listing_sources__listing_id',
  );

  $$ListingSourcesTableProcessedTableManager get listingSourcesRefs {
    final manager = $$ListingSourcesTableTableManager(
      $_db,
      $_db.listingSources,
    ).filter((f) => f.listingId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_listingSourcesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ListingAppliancesTable, List<ListingAppliance>>
  _listingAppliancesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.listingAppliances,
        aliasName: 'listings__id__listing_appliances__listing_id',
      );

  $$ListingAppliancesTableProcessedTableManager get listingAppliancesRefs {
    final manager = $$ListingAppliancesTableTableManager(
      $_db,
      $_db.listingAppliances,
    ).filter((f) => f.listingId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _listingAppliancesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ListingProsTable, List<ListingPro>>
  _listingProsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.listingPros,
    aliasName: 'listings__id__listing_pros__listing_id',
  );

  $$ListingProsTableProcessedTableManager get listingProsRefs {
    final manager = $$ListingProsTableTableManager(
      $_db,
      $_db.listingPros,
    ).filter((f) => f.listingId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_listingProsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ListingConsTable, List<ListingCon>>
  _listingConsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.listingCons,
    aliasName: 'listings__id__listing_cons__listing_id',
  );

  $$ListingConsTableProcessedTableManager get listingConsRefs {
    final manager = $$ListingConsTableTableManager(
      $_db,
      $_db.listingCons,
    ).filter((f) => f.listingId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_listingConsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$MediaItemsTable, List<MediaItem>>
  _mediaItemsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.mediaItems,
    aliasName: 'listings__id__media_items__listing_id',
  );

  $$MediaItemsTableProcessedTableManager get mediaItemsRefs {
    final manager = $$MediaItemsTableTableManager(
      $_db,
      $_db.mediaItems,
    ).filter((f) => f.listingId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_mediaItemsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ListingGroupsTable, List<ListingGroup>>
  _listingGroupsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.listingGroups,
    aliasName: 'listings__id__listing_groups__listing_id',
  );

  $$ListingGroupsTableProcessedTableManager get listingGroupsRefs {
    final manager = $$ListingGroupsTableTableManager(
      $_db,
      $_db.listingGroups,
    ).filter((f) => f.listingId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_listingGroupsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ListingsTableFilterComposer
    extends Composer<_$AppDatabase, $ListingsTable> {
  $$ListingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get nearestDoorDistanceMeters => $composableBuilder(
    column: $table.nearestDoorDistanceMeters,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fullAddressText => $composableBuilder(
    column: $table.fullAddressText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<RentalType?, RentalType, String>
  get rentalType => $composableBuilder(
    column: $table.rentalType,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<LandlordType?, LandlordType, String>
  get landlordType => $composableBuilder(
    column: $table.landlordType,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<ViewingStatus, ViewingStatus, String>
  get viewingStatus => $composableBuilder(
    column: $table.viewingStatus,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<DateTime> get viewingDate => $composableBuilder(
    column: $table.viewingDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get landlordName => $composableBuilder(
    column: $table.landlordName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get landlordPhone => $composableBuilder(
    column: $table.landlordPhone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get landlordWechat => $composableBuilder(
    column: $table.landlordWechat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get landlordContactNote => $composableBuilder(
    column: $table.landlordContactNote,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get buildingArea => $composableBuilder(
    column: $table.buildingArea,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get layoutRooms => $composableBuilder(
    column: $table.layoutRooms,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get layoutHalls => $composableBuilder(
    column: $table.layoutHalls,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get layoutBathrooms => $composableBuilder(
    column: $table.layoutBathrooms,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get floor => $composableBuilder(
    column: $table.floor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalFloors => $composableBuilder(
    column: $table.totalFloors,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hasElevator => $composableBuilder(
    column: $table.hasElevator,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Orientation?, Orientation, String>
  get orientation => $composableBuilder(
    column: $table.orientation,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<DecorationLevel?, DecorationLevel, String>
  get decorationLevel => $composableBuilder(
    column: $table.decorationLevel,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<Balcony?, Balcony, String> get balcony =>
      $composableBuilder(
        column: $table.balcony,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<KitchenType?, KitchenType, String>
  get kitchenType => $composableBuilder(
    column: $table.kitchenType,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get bathroomCount => $composableBuilder(
    column: $table.bathroomCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<BathroomType?, BathroomType, String>
  get bathroomType => $composableBuilder(
    column: $table.bathroomType,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<bool> get bathroomWetDrySeparated => $composableBuilder(
    column: $table.bathroomWetDrySeparated,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get monthlyRent => $composableBuilder(
    column: $table.monthlyRent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get depositMonths => $composableBuilder(
    column: $table.depositMonths,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get paymentCycleMonths => $composableBuilder(
    column: $table.paymentCycleMonths,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<BillingMethod?, BillingMethod, String>
  get waterBillingMethod => $composableBuilder(
    column: $table.waterBillingMethod,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<double> get waterUnitPrice => $composableBuilder(
    column: $table.waterUnitPrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get waterMonthlyEstimate => $composableBuilder(
    column: $table.waterMonthlyEstimate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<BillingMethod?, BillingMethod, String>
  get electricityBillingMethod => $composableBuilder(
    column: $table.electricityBillingMethod,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<double> get electricityUnitPrice => $composableBuilder(
    column: $table.electricityUnitPrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get electricityMonthlyEstimate => $composableBuilder(
    column: $table.electricityMonthlyEstimate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<AgencyFeeType?, AgencyFeeType, String>
  get agencyFeeType => $composableBuilder(
    column: $table.agencyFeeType,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<double> get agencyFeeValue => $composableBuilder(
    column: $table.agencyFeeValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get minLeaseMonths => $composableBuilder(
    column: $table.minLeaseMonths,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get availableFrom => $composableBuilder(
    column: $table.availableFrom,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get daylightDayLevel => $composableBuilder(
    column: $table.daylightDayLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get daylightDayLux => $composableBuilder(
    column: $table.daylightDayLux,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get daylightDayNote => $composableBuilder(
    column: $table.daylightDayNote,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get daylightNightLevel => $composableBuilder(
    column: $table.daylightNightLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get daylightNightLux => $composableBuilder(
    column: $table.daylightNightLux,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get daylightNightNote => $composableBuilder(
    column: $table.daylightNightNote,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get noiseDayLevel => $composableBuilder(
    column: $table.noiseDayLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get noiseDayDb => $composableBuilder(
    column: $table.noiseDayDb,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get noiseDayNote => $composableBuilder(
    column: $table.noiseDayNote,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get noiseNightLevel => $composableBuilder(
    column: $table.noiseNightLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get noiseNightDb => $composableBuilder(
    column: $table.noiseNightDb,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get noiseNightNote => $composableBuilder(
    column: $table.noiseNightNote,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hygieneLevel => $composableBuilder(
    column: $table.hygieneLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hygieneNote => $composableBuilder(
    column: $table.hygieneNote,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get waterPressureLevel => $composableBuilder(
    column: $table.waterPressureLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get waterPressureNote => $composableBuilder(
    column: $table.waterPressureNote,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get drainageLevel => $composableBuilder(
    column: $table.drainageLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get drainageNote => $composableBuilder(
    column: $table.drainageNote,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get landlordImpression => $composableBuilder(
    column: $table.landlordImpression,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get overallRating => $composableBuilder(
    column: $table.overallRating,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> listingExtraFeesRefs(
    Expression<bool> Function($$ListingExtraFeesTableFilterComposer f) f,
  ) {
    final $$ListingExtraFeesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.listingExtraFees,
      getReferencedColumn: (t) => t.listingId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListingExtraFeesTableFilterComposer(
            $db: $db,
            $table: $db.listingExtraFees,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> listingSourcesRefs(
    Expression<bool> Function($$ListingSourcesTableFilterComposer f) f,
  ) {
    final $$ListingSourcesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.listingSources,
      getReferencedColumn: (t) => t.listingId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListingSourcesTableFilterComposer(
            $db: $db,
            $table: $db.listingSources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> listingAppliancesRefs(
    Expression<bool> Function($$ListingAppliancesTableFilterComposer f) f,
  ) {
    final $$ListingAppliancesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.listingAppliances,
      getReferencedColumn: (t) => t.listingId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListingAppliancesTableFilterComposer(
            $db: $db,
            $table: $db.listingAppliances,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> listingProsRefs(
    Expression<bool> Function($$ListingProsTableFilterComposer f) f,
  ) {
    final $$ListingProsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.listingPros,
      getReferencedColumn: (t) => t.listingId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListingProsTableFilterComposer(
            $db: $db,
            $table: $db.listingPros,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> listingConsRefs(
    Expression<bool> Function($$ListingConsTableFilterComposer f) f,
  ) {
    final $$ListingConsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.listingCons,
      getReferencedColumn: (t) => t.listingId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListingConsTableFilterComposer(
            $db: $db,
            $table: $db.listingCons,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> mediaItemsRefs(
    Expression<bool> Function($$MediaItemsTableFilterComposer f) f,
  ) {
    final $$MediaItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mediaItems,
      getReferencedColumn: (t) => t.listingId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MediaItemsTableFilterComposer(
            $db: $db,
            $table: $db.mediaItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> listingGroupsRefs(
    Expression<bool> Function($$ListingGroupsTableFilterComposer f) f,
  ) {
    final $$ListingGroupsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.listingGroups,
      getReferencedColumn: (t) => t.listingId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListingGroupsTableFilterComposer(
            $db: $db,
            $table: $db.listingGroups,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ListingsTableOrderingComposer
    extends Composer<_$AppDatabase, $ListingsTable> {
  $$ListingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get nearestDoorDistanceMeters => $composableBuilder(
    column: $table.nearestDoorDistanceMeters,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fullAddressText => $composableBuilder(
    column: $table.fullAddressText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rentalType => $composableBuilder(
    column: $table.rentalType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get landlordType => $composableBuilder(
    column: $table.landlordType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get viewingStatus => $composableBuilder(
    column: $table.viewingStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get viewingDate => $composableBuilder(
    column: $table.viewingDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get landlordName => $composableBuilder(
    column: $table.landlordName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get landlordPhone => $composableBuilder(
    column: $table.landlordPhone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get landlordWechat => $composableBuilder(
    column: $table.landlordWechat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get landlordContactNote => $composableBuilder(
    column: $table.landlordContactNote,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get buildingArea => $composableBuilder(
    column: $table.buildingArea,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get layoutRooms => $composableBuilder(
    column: $table.layoutRooms,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get layoutHalls => $composableBuilder(
    column: $table.layoutHalls,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get layoutBathrooms => $composableBuilder(
    column: $table.layoutBathrooms,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get floor => $composableBuilder(
    column: $table.floor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalFloors => $composableBuilder(
    column: $table.totalFloors,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hasElevator => $composableBuilder(
    column: $table.hasElevator,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get orientation => $composableBuilder(
    column: $table.orientation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get decorationLevel => $composableBuilder(
    column: $table.decorationLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get balcony => $composableBuilder(
    column: $table.balcony,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kitchenType => $composableBuilder(
    column: $table.kitchenType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get bathroomCount => $composableBuilder(
    column: $table.bathroomCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bathroomType => $composableBuilder(
    column: $table.bathroomType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get bathroomWetDrySeparated => $composableBuilder(
    column: $table.bathroomWetDrySeparated,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get monthlyRent => $composableBuilder(
    column: $table.monthlyRent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get depositMonths => $composableBuilder(
    column: $table.depositMonths,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get paymentCycleMonths => $composableBuilder(
    column: $table.paymentCycleMonths,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get waterBillingMethod => $composableBuilder(
    column: $table.waterBillingMethod,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get waterUnitPrice => $composableBuilder(
    column: $table.waterUnitPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get waterMonthlyEstimate => $composableBuilder(
    column: $table.waterMonthlyEstimate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get electricityBillingMethod => $composableBuilder(
    column: $table.electricityBillingMethod,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get electricityUnitPrice => $composableBuilder(
    column: $table.electricityUnitPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get electricityMonthlyEstimate => $composableBuilder(
    column: $table.electricityMonthlyEstimate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get agencyFeeType => $composableBuilder(
    column: $table.agencyFeeType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get agencyFeeValue => $composableBuilder(
    column: $table.agencyFeeValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get minLeaseMonths => $composableBuilder(
    column: $table.minLeaseMonths,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get availableFrom => $composableBuilder(
    column: $table.availableFrom,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get daylightDayLevel => $composableBuilder(
    column: $table.daylightDayLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get daylightDayLux => $composableBuilder(
    column: $table.daylightDayLux,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get daylightDayNote => $composableBuilder(
    column: $table.daylightDayNote,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get daylightNightLevel => $composableBuilder(
    column: $table.daylightNightLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get daylightNightLux => $composableBuilder(
    column: $table.daylightNightLux,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get daylightNightNote => $composableBuilder(
    column: $table.daylightNightNote,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get noiseDayLevel => $composableBuilder(
    column: $table.noiseDayLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get noiseDayDb => $composableBuilder(
    column: $table.noiseDayDb,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get noiseDayNote => $composableBuilder(
    column: $table.noiseDayNote,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get noiseNightLevel => $composableBuilder(
    column: $table.noiseNightLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get noiseNightDb => $composableBuilder(
    column: $table.noiseNightDb,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get noiseNightNote => $composableBuilder(
    column: $table.noiseNightNote,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hygieneLevel => $composableBuilder(
    column: $table.hygieneLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hygieneNote => $composableBuilder(
    column: $table.hygieneNote,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get waterPressureLevel => $composableBuilder(
    column: $table.waterPressureLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get waterPressureNote => $composableBuilder(
    column: $table.waterPressureNote,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get drainageLevel => $composableBuilder(
    column: $table.drainageLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get drainageNote => $composableBuilder(
    column: $table.drainageNote,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get landlordImpression => $composableBuilder(
    column: $table.landlordImpression,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get overallRating => $composableBuilder(
    column: $table.overallRating,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ListingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ListingsTable> {
  $$ListingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<double> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<double> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<int> get nearestDoorDistanceMeters => $composableBuilder(
    column: $table.nearestDoorDistanceMeters,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fullAddressText => $composableBuilder(
    column: $table.fullAddressText,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<RentalType?, String> get rentalType =>
      $composableBuilder(
        column: $table.rentalType,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<LandlordType?, String> get landlordType =>
      $composableBuilder(
        column: $table.landlordType,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<ViewingStatus, String> get viewingStatus =>
      $composableBuilder(
        column: $table.viewingStatus,
        builder: (column) => column,
      );

  GeneratedColumn<DateTime> get viewingDate => $composableBuilder(
    column: $table.viewingDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get landlordName => $composableBuilder(
    column: $table.landlordName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get landlordPhone => $composableBuilder(
    column: $table.landlordPhone,
    builder: (column) => column,
  );

  GeneratedColumn<String> get landlordWechat => $composableBuilder(
    column: $table.landlordWechat,
    builder: (column) => column,
  );

  GeneratedColumn<String> get landlordContactNote => $composableBuilder(
    column: $table.landlordContactNote,
    builder: (column) => column,
  );

  GeneratedColumn<double> get buildingArea => $composableBuilder(
    column: $table.buildingArea,
    builder: (column) => column,
  );

  GeneratedColumn<int> get layoutRooms => $composableBuilder(
    column: $table.layoutRooms,
    builder: (column) => column,
  );

  GeneratedColumn<int> get layoutHalls => $composableBuilder(
    column: $table.layoutHalls,
    builder: (column) => column,
  );

  GeneratedColumn<int> get layoutBathrooms => $composableBuilder(
    column: $table.layoutBathrooms,
    builder: (column) => column,
  );

  GeneratedColumn<int> get floor =>
      $composableBuilder(column: $table.floor, builder: (column) => column);

  GeneratedColumn<int> get totalFloors => $composableBuilder(
    column: $table.totalFloors,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get hasElevator => $composableBuilder(
    column: $table.hasElevator,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<Orientation?, String> get orientation =>
      $composableBuilder(
        column: $table.orientation,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<DecorationLevel?, String>
  get decorationLevel => $composableBuilder(
    column: $table.decorationLevel,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<Balcony?, String> get balcony =>
      $composableBuilder(column: $table.balcony, builder: (column) => column);

  GeneratedColumnWithTypeConverter<KitchenType?, String> get kitchenType =>
      $composableBuilder(
        column: $table.kitchenType,
        builder: (column) => column,
      );

  GeneratedColumn<int> get bathroomCount => $composableBuilder(
    column: $table.bathroomCount,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<BathroomType?, String> get bathroomType =>
      $composableBuilder(
        column: $table.bathroomType,
        builder: (column) => column,
      );

  GeneratedColumn<bool> get bathroomWetDrySeparated => $composableBuilder(
    column: $table.bathroomWetDrySeparated,
    builder: (column) => column,
  );

  GeneratedColumn<double> get monthlyRent => $composableBuilder(
    column: $table.monthlyRent,
    builder: (column) => column,
  );

  GeneratedColumn<int> get depositMonths => $composableBuilder(
    column: $table.depositMonths,
    builder: (column) => column,
  );

  GeneratedColumn<int> get paymentCycleMonths => $composableBuilder(
    column: $table.paymentCycleMonths,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<BillingMethod?, String>
  get waterBillingMethod => $composableBuilder(
    column: $table.waterBillingMethod,
    builder: (column) => column,
  );

  GeneratedColumn<double> get waterUnitPrice => $composableBuilder(
    column: $table.waterUnitPrice,
    builder: (column) => column,
  );

  GeneratedColumn<double> get waterMonthlyEstimate => $composableBuilder(
    column: $table.waterMonthlyEstimate,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<BillingMethod?, String>
  get electricityBillingMethod => $composableBuilder(
    column: $table.electricityBillingMethod,
    builder: (column) => column,
  );

  GeneratedColumn<double> get electricityUnitPrice => $composableBuilder(
    column: $table.electricityUnitPrice,
    builder: (column) => column,
  );

  GeneratedColumn<double> get electricityMonthlyEstimate => $composableBuilder(
    column: $table.electricityMonthlyEstimate,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<AgencyFeeType?, String> get agencyFeeType =>
      $composableBuilder(
        column: $table.agencyFeeType,
        builder: (column) => column,
      );

  GeneratedColumn<double> get agencyFeeValue => $composableBuilder(
    column: $table.agencyFeeValue,
    builder: (column) => column,
  );

  GeneratedColumn<int> get minLeaseMonths => $composableBuilder(
    column: $table.minLeaseMonths,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get availableFrom => $composableBuilder(
    column: $table.availableFrom,
    builder: (column) => column,
  );

  GeneratedColumn<int> get daylightDayLevel => $composableBuilder(
    column: $table.daylightDayLevel,
    builder: (column) => column,
  );

  GeneratedColumn<double> get daylightDayLux => $composableBuilder(
    column: $table.daylightDayLux,
    builder: (column) => column,
  );

  GeneratedColumn<String> get daylightDayNote => $composableBuilder(
    column: $table.daylightDayNote,
    builder: (column) => column,
  );

  GeneratedColumn<int> get daylightNightLevel => $composableBuilder(
    column: $table.daylightNightLevel,
    builder: (column) => column,
  );

  GeneratedColumn<double> get daylightNightLux => $composableBuilder(
    column: $table.daylightNightLux,
    builder: (column) => column,
  );

  GeneratedColumn<String> get daylightNightNote => $composableBuilder(
    column: $table.daylightNightNote,
    builder: (column) => column,
  );

  GeneratedColumn<int> get noiseDayLevel => $composableBuilder(
    column: $table.noiseDayLevel,
    builder: (column) => column,
  );

  GeneratedColumn<double> get noiseDayDb => $composableBuilder(
    column: $table.noiseDayDb,
    builder: (column) => column,
  );

  GeneratedColumn<String> get noiseDayNote => $composableBuilder(
    column: $table.noiseDayNote,
    builder: (column) => column,
  );

  GeneratedColumn<int> get noiseNightLevel => $composableBuilder(
    column: $table.noiseNightLevel,
    builder: (column) => column,
  );

  GeneratedColumn<double> get noiseNightDb => $composableBuilder(
    column: $table.noiseNightDb,
    builder: (column) => column,
  );

  GeneratedColumn<String> get noiseNightNote => $composableBuilder(
    column: $table.noiseNightNote,
    builder: (column) => column,
  );

  GeneratedColumn<int> get hygieneLevel => $composableBuilder(
    column: $table.hygieneLevel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get hygieneNote => $composableBuilder(
    column: $table.hygieneNote,
    builder: (column) => column,
  );

  GeneratedColumn<int> get waterPressureLevel => $composableBuilder(
    column: $table.waterPressureLevel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get waterPressureNote => $composableBuilder(
    column: $table.waterPressureNote,
    builder: (column) => column,
  );

  GeneratedColumn<int> get drainageLevel => $composableBuilder(
    column: $table.drainageLevel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get drainageNote => $composableBuilder(
    column: $table.drainageNote,
    builder: (column) => column,
  );

  GeneratedColumn<String> get landlordImpression => $composableBuilder(
    column: $table.landlordImpression,
    builder: (column) => column,
  );

  GeneratedColumn<int> get overallRating => $composableBuilder(
    column: $table.overallRating,
    builder: (column) => column,
  );

  Expression<T> listingExtraFeesRefs<T extends Object>(
    Expression<T> Function($$ListingExtraFeesTableAnnotationComposer a) f,
  ) {
    final $$ListingExtraFeesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.listingExtraFees,
      getReferencedColumn: (t) => t.listingId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListingExtraFeesTableAnnotationComposer(
            $db: $db,
            $table: $db.listingExtraFees,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> listingSourcesRefs<T extends Object>(
    Expression<T> Function($$ListingSourcesTableAnnotationComposer a) f,
  ) {
    final $$ListingSourcesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.listingSources,
      getReferencedColumn: (t) => t.listingId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListingSourcesTableAnnotationComposer(
            $db: $db,
            $table: $db.listingSources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> listingAppliancesRefs<T extends Object>(
    Expression<T> Function($$ListingAppliancesTableAnnotationComposer a) f,
  ) {
    final $$ListingAppliancesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.listingAppliances,
          getReferencedColumn: (t) => t.listingId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ListingAppliancesTableAnnotationComposer(
                $db: $db,
                $table: $db.listingAppliances,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> listingProsRefs<T extends Object>(
    Expression<T> Function($$ListingProsTableAnnotationComposer a) f,
  ) {
    final $$ListingProsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.listingPros,
      getReferencedColumn: (t) => t.listingId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListingProsTableAnnotationComposer(
            $db: $db,
            $table: $db.listingPros,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> listingConsRefs<T extends Object>(
    Expression<T> Function($$ListingConsTableAnnotationComposer a) f,
  ) {
    final $$ListingConsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.listingCons,
      getReferencedColumn: (t) => t.listingId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListingConsTableAnnotationComposer(
            $db: $db,
            $table: $db.listingCons,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> mediaItemsRefs<T extends Object>(
    Expression<T> Function($$MediaItemsTableAnnotationComposer a) f,
  ) {
    final $$MediaItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mediaItems,
      getReferencedColumn: (t) => t.listingId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MediaItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.mediaItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> listingGroupsRefs<T extends Object>(
    Expression<T> Function($$ListingGroupsTableAnnotationComposer a) f,
  ) {
    final $$ListingGroupsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.listingGroups,
      getReferencedColumn: (t) => t.listingId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListingGroupsTableAnnotationComposer(
            $db: $db,
            $table: $db.listingGroups,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ListingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ListingsTable,
          Listing,
          $$ListingsTableFilterComposer,
          $$ListingsTableOrderingComposer,
          $$ListingsTableAnnotationComposer,
          $$ListingsTableCreateCompanionBuilder,
          $$ListingsTableUpdateCompanionBuilder,
          (Listing, $$ListingsTableReferences),
          Listing,
          PrefetchHooks Function({
            bool listingExtraFeesRefs,
            bool listingSourcesRefs,
            bool listingAppliancesRefs,
            bool listingProsRefs,
            bool listingConsRefs,
            bool mediaItemsRefs,
            bool listingGroupsRefs,
          })
        > {
  $$ListingsTableTableManager(_$AppDatabase db, $ListingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ListingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ListingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ListingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<double?> longitude = const Value.absent(),
                Value<double?> latitude = const Value.absent(),
                Value<int?> nearestDoorDistanceMeters = const Value.absent(),
                Value<String?> fullAddressText = const Value.absent(),
                Value<RentalType?> rentalType = const Value.absent(),
                Value<LandlordType?> landlordType = const Value.absent(),
                Value<ViewingStatus> viewingStatus = const Value.absent(),
                Value<DateTime?> viewingDate = const Value.absent(),
                Value<String?> landlordName = const Value.absent(),
                Value<String?> landlordPhone = const Value.absent(),
                Value<String?> landlordWechat = const Value.absent(),
                Value<String?> landlordContactNote = const Value.absent(),
                Value<double?> buildingArea = const Value.absent(),
                Value<int?> layoutRooms = const Value.absent(),
                Value<int?> layoutHalls = const Value.absent(),
                Value<int?> layoutBathrooms = const Value.absent(),
                Value<int?> floor = const Value.absent(),
                Value<int?> totalFloors = const Value.absent(),
                Value<bool?> hasElevator = const Value.absent(),
                Value<Orientation?> orientation = const Value.absent(),
                Value<DecorationLevel?> decorationLevel = const Value.absent(),
                Value<Balcony?> balcony = const Value.absent(),
                Value<KitchenType?> kitchenType = const Value.absent(),
                Value<int?> bathroomCount = const Value.absent(),
                Value<BathroomType?> bathroomType = const Value.absent(),
                Value<bool?> bathroomWetDrySeparated = const Value.absent(),
                Value<double?> monthlyRent = const Value.absent(),
                Value<int?> depositMonths = const Value.absent(),
                Value<int?> paymentCycleMonths = const Value.absent(),
                Value<BillingMethod?> waterBillingMethod = const Value.absent(),
                Value<double?> waterUnitPrice = const Value.absent(),
                Value<double?> waterMonthlyEstimate = const Value.absent(),
                Value<BillingMethod?> electricityBillingMethod =
                    const Value.absent(),
                Value<double?> electricityUnitPrice = const Value.absent(),
                Value<double?> electricityMonthlyEstimate =
                    const Value.absent(),
                Value<AgencyFeeType?> agencyFeeType = const Value.absent(),
                Value<double?> agencyFeeValue = const Value.absent(),
                Value<int?> minLeaseMonths = const Value.absent(),
                Value<DateTime?> availableFrom = const Value.absent(),
                Value<int?> daylightDayLevel = const Value.absent(),
                Value<double?> daylightDayLux = const Value.absent(),
                Value<String?> daylightDayNote = const Value.absent(),
                Value<int?> daylightNightLevel = const Value.absent(),
                Value<double?> daylightNightLux = const Value.absent(),
                Value<String?> daylightNightNote = const Value.absent(),
                Value<int?> noiseDayLevel = const Value.absent(),
                Value<double?> noiseDayDb = const Value.absent(),
                Value<String?> noiseDayNote = const Value.absent(),
                Value<int?> noiseNightLevel = const Value.absent(),
                Value<double?> noiseNightDb = const Value.absent(),
                Value<String?> noiseNightNote = const Value.absent(),
                Value<int?> hygieneLevel = const Value.absent(),
                Value<String?> hygieneNote = const Value.absent(),
                Value<int?> waterPressureLevel = const Value.absent(),
                Value<String?> waterPressureNote = const Value.absent(),
                Value<int?> drainageLevel = const Value.absent(),
                Value<String?> drainageNote = const Value.absent(),
                Value<String?> landlordImpression = const Value.absent(),
                Value<int?> overallRating = const Value.absent(),
              }) => ListingsCompanion(
                id: id,
                name: name,
                createdAt: createdAt,
                updatedAt: updatedAt,
                address: address,
                longitude: longitude,
                latitude: latitude,
                nearestDoorDistanceMeters: nearestDoorDistanceMeters,
                fullAddressText: fullAddressText,
                rentalType: rentalType,
                landlordType: landlordType,
                viewingStatus: viewingStatus,
                viewingDate: viewingDate,
                landlordName: landlordName,
                landlordPhone: landlordPhone,
                landlordWechat: landlordWechat,
                landlordContactNote: landlordContactNote,
                buildingArea: buildingArea,
                layoutRooms: layoutRooms,
                layoutHalls: layoutHalls,
                layoutBathrooms: layoutBathrooms,
                floor: floor,
                totalFloors: totalFloors,
                hasElevator: hasElevator,
                orientation: orientation,
                decorationLevel: decorationLevel,
                balcony: balcony,
                kitchenType: kitchenType,
                bathroomCount: bathroomCount,
                bathroomType: bathroomType,
                bathroomWetDrySeparated: bathroomWetDrySeparated,
                monthlyRent: monthlyRent,
                depositMonths: depositMonths,
                paymentCycleMonths: paymentCycleMonths,
                waterBillingMethod: waterBillingMethod,
                waterUnitPrice: waterUnitPrice,
                waterMonthlyEstimate: waterMonthlyEstimate,
                electricityBillingMethod: electricityBillingMethod,
                electricityUnitPrice: electricityUnitPrice,
                electricityMonthlyEstimate: electricityMonthlyEstimate,
                agencyFeeType: agencyFeeType,
                agencyFeeValue: agencyFeeValue,
                minLeaseMonths: minLeaseMonths,
                availableFrom: availableFrom,
                daylightDayLevel: daylightDayLevel,
                daylightDayLux: daylightDayLux,
                daylightDayNote: daylightDayNote,
                daylightNightLevel: daylightNightLevel,
                daylightNightLux: daylightNightLux,
                daylightNightNote: daylightNightNote,
                noiseDayLevel: noiseDayLevel,
                noiseDayDb: noiseDayDb,
                noiseDayNote: noiseDayNote,
                noiseNightLevel: noiseNightLevel,
                noiseNightDb: noiseNightDb,
                noiseNightNote: noiseNightNote,
                hygieneLevel: hygieneLevel,
                hygieneNote: hygieneNote,
                waterPressureLevel: waterPressureLevel,
                waterPressureNote: waterPressureNote,
                drainageLevel: drainageLevel,
                drainageNote: drainageNote,
                landlordImpression: landlordImpression,
                overallRating: overallRating,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<String?> address = const Value.absent(),
                Value<double?> longitude = const Value.absent(),
                Value<double?> latitude = const Value.absent(),
                Value<int?> nearestDoorDistanceMeters = const Value.absent(),
                Value<String?> fullAddressText = const Value.absent(),
                Value<RentalType?> rentalType = const Value.absent(),
                Value<LandlordType?> landlordType = const Value.absent(),
                required ViewingStatus viewingStatus,
                Value<DateTime?> viewingDate = const Value.absent(),
                Value<String?> landlordName = const Value.absent(),
                Value<String?> landlordPhone = const Value.absent(),
                Value<String?> landlordWechat = const Value.absent(),
                Value<String?> landlordContactNote = const Value.absent(),
                Value<double?> buildingArea = const Value.absent(),
                Value<int?> layoutRooms = const Value.absent(),
                Value<int?> layoutHalls = const Value.absent(),
                Value<int?> layoutBathrooms = const Value.absent(),
                Value<int?> floor = const Value.absent(),
                Value<int?> totalFloors = const Value.absent(),
                Value<bool?> hasElevator = const Value.absent(),
                Value<Orientation?> orientation = const Value.absent(),
                Value<DecorationLevel?> decorationLevel = const Value.absent(),
                Value<Balcony?> balcony = const Value.absent(),
                Value<KitchenType?> kitchenType = const Value.absent(),
                Value<int?> bathroomCount = const Value.absent(),
                Value<BathroomType?> bathroomType = const Value.absent(),
                Value<bool?> bathroomWetDrySeparated = const Value.absent(),
                Value<double?> monthlyRent = const Value.absent(),
                Value<int?> depositMonths = const Value.absent(),
                Value<int?> paymentCycleMonths = const Value.absent(),
                Value<BillingMethod?> waterBillingMethod = const Value.absent(),
                Value<double?> waterUnitPrice = const Value.absent(),
                Value<double?> waterMonthlyEstimate = const Value.absent(),
                Value<BillingMethod?> electricityBillingMethod =
                    const Value.absent(),
                Value<double?> electricityUnitPrice = const Value.absent(),
                Value<double?> electricityMonthlyEstimate =
                    const Value.absent(),
                Value<AgencyFeeType?> agencyFeeType = const Value.absent(),
                Value<double?> agencyFeeValue = const Value.absent(),
                Value<int?> minLeaseMonths = const Value.absent(),
                Value<DateTime?> availableFrom = const Value.absent(),
                Value<int?> daylightDayLevel = const Value.absent(),
                Value<double?> daylightDayLux = const Value.absent(),
                Value<String?> daylightDayNote = const Value.absent(),
                Value<int?> daylightNightLevel = const Value.absent(),
                Value<double?> daylightNightLux = const Value.absent(),
                Value<String?> daylightNightNote = const Value.absent(),
                Value<int?> noiseDayLevel = const Value.absent(),
                Value<double?> noiseDayDb = const Value.absent(),
                Value<String?> noiseDayNote = const Value.absent(),
                Value<int?> noiseNightLevel = const Value.absent(),
                Value<double?> noiseNightDb = const Value.absent(),
                Value<String?> noiseNightNote = const Value.absent(),
                Value<int?> hygieneLevel = const Value.absent(),
                Value<String?> hygieneNote = const Value.absent(),
                Value<int?> waterPressureLevel = const Value.absent(),
                Value<String?> waterPressureNote = const Value.absent(),
                Value<int?> drainageLevel = const Value.absent(),
                Value<String?> drainageNote = const Value.absent(),
                Value<String?> landlordImpression = const Value.absent(),
                Value<int?> overallRating = const Value.absent(),
              }) => ListingsCompanion.insert(
                id: id,
                name: name,
                createdAt: createdAt,
                updatedAt: updatedAt,
                address: address,
                longitude: longitude,
                latitude: latitude,
                nearestDoorDistanceMeters: nearestDoorDistanceMeters,
                fullAddressText: fullAddressText,
                rentalType: rentalType,
                landlordType: landlordType,
                viewingStatus: viewingStatus,
                viewingDate: viewingDate,
                landlordName: landlordName,
                landlordPhone: landlordPhone,
                landlordWechat: landlordWechat,
                landlordContactNote: landlordContactNote,
                buildingArea: buildingArea,
                layoutRooms: layoutRooms,
                layoutHalls: layoutHalls,
                layoutBathrooms: layoutBathrooms,
                floor: floor,
                totalFloors: totalFloors,
                hasElevator: hasElevator,
                orientation: orientation,
                decorationLevel: decorationLevel,
                balcony: balcony,
                kitchenType: kitchenType,
                bathroomCount: bathroomCount,
                bathroomType: bathroomType,
                bathroomWetDrySeparated: bathroomWetDrySeparated,
                monthlyRent: monthlyRent,
                depositMonths: depositMonths,
                paymentCycleMonths: paymentCycleMonths,
                waterBillingMethod: waterBillingMethod,
                waterUnitPrice: waterUnitPrice,
                waterMonthlyEstimate: waterMonthlyEstimate,
                electricityBillingMethod: electricityBillingMethod,
                electricityUnitPrice: electricityUnitPrice,
                electricityMonthlyEstimate: electricityMonthlyEstimate,
                agencyFeeType: agencyFeeType,
                agencyFeeValue: agencyFeeValue,
                minLeaseMonths: minLeaseMonths,
                availableFrom: availableFrom,
                daylightDayLevel: daylightDayLevel,
                daylightDayLux: daylightDayLux,
                daylightDayNote: daylightDayNote,
                daylightNightLevel: daylightNightLevel,
                daylightNightLux: daylightNightLux,
                daylightNightNote: daylightNightNote,
                noiseDayLevel: noiseDayLevel,
                noiseDayDb: noiseDayDb,
                noiseDayNote: noiseDayNote,
                noiseNightLevel: noiseNightLevel,
                noiseNightDb: noiseNightDb,
                noiseNightNote: noiseNightNote,
                hygieneLevel: hygieneLevel,
                hygieneNote: hygieneNote,
                waterPressureLevel: waterPressureLevel,
                waterPressureNote: waterPressureNote,
                drainageLevel: drainageLevel,
                drainageNote: drainageNote,
                landlordImpression: landlordImpression,
                overallRating: overallRating,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ListingsTable, Listing>(table),
                  $$ListingsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                listingExtraFeesRefs = false,
                listingSourcesRefs = false,
                listingAppliancesRefs = false,
                listingProsRefs = false,
                listingConsRefs = false,
                mediaItemsRefs = false,
                listingGroupsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (listingExtraFeesRefs) db.listingExtraFees,
                    if (listingSourcesRefs) db.listingSources,
                    if (listingAppliancesRefs) db.listingAppliances,
                    if (listingProsRefs) db.listingPros,
                    if (listingConsRefs) db.listingCons,
                    if (mediaItemsRefs) db.mediaItems,
                    if (listingGroupsRefs) db.listingGroups,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (listingExtraFeesRefs)
                        await $_getPrefetchedDataByColumns<
                          Listing,
                          $ListingsTable,
                          ListingExtraFee,
                          $ListingExtraFeesTable
                        >(
                          currentTable: table,
                          referencedTable: $$ListingsTableReferences
                              ._listingExtraFeesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ListingsTableReferences(
                                db,
                                table,
                                p0,
                              ).listingExtraFeesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'listing_id',
                          typedResults: items,
                        ),
                      if (listingSourcesRefs)
                        await $_getPrefetchedDataByColumns<
                          Listing,
                          $ListingsTable,
                          ListingSource,
                          $ListingSourcesTable
                        >(
                          currentTable: table,
                          referencedTable: $$ListingsTableReferences
                              ._listingSourcesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ListingsTableReferences(
                                db,
                                table,
                                p0,
                              ).listingSourcesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'listing_id',
                          typedResults: items,
                        ),
                      if (listingAppliancesRefs)
                        await $_getPrefetchedDataByColumns<
                          Listing,
                          $ListingsTable,
                          ListingAppliance,
                          $ListingAppliancesTable
                        >(
                          currentTable: table,
                          referencedTable: $$ListingsTableReferences
                              ._listingAppliancesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ListingsTableReferences(
                                db,
                                table,
                                p0,
                              ).listingAppliancesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'listing_id',
                          typedResults: items,
                        ),
                      if (listingProsRefs)
                        await $_getPrefetchedDataByColumns<
                          Listing,
                          $ListingsTable,
                          ListingPro,
                          $ListingProsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ListingsTableReferences
                              ._listingProsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ListingsTableReferences(
                                db,
                                table,
                                p0,
                              ).listingProsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'listing_id',
                          typedResults: items,
                        ),
                      if (listingConsRefs)
                        await $_getPrefetchedDataByColumns<
                          Listing,
                          $ListingsTable,
                          ListingCon,
                          $ListingConsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ListingsTableReferences
                              ._listingConsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ListingsTableReferences(
                                db,
                                table,
                                p0,
                              ).listingConsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'listing_id',
                          typedResults: items,
                        ),
                      if (mediaItemsRefs)
                        await $_getPrefetchedDataByColumns<
                          Listing,
                          $ListingsTable,
                          MediaItem,
                          $MediaItemsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ListingsTableReferences
                              ._mediaItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ListingsTableReferences(
                                db,
                                table,
                                p0,
                              ).mediaItemsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'listing_id',
                          typedResults: items,
                        ),
                      if (listingGroupsRefs)
                        await $_getPrefetchedDataByColumns<
                          Listing,
                          $ListingsTable,
                          ListingGroup,
                          $ListingGroupsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ListingsTableReferences
                              ._listingGroupsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ListingsTableReferences(
                                db,
                                table,
                                p0,
                              ).listingGroupsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'listing_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ListingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ListingsTable,
      Listing,
      $$ListingsTableFilterComposer,
      $$ListingsTableOrderingComposer,
      $$ListingsTableAnnotationComposer,
      $$ListingsTableCreateCompanionBuilder,
      $$ListingsTableUpdateCompanionBuilder,
      (Listing, $$ListingsTableReferences),
      Listing,
      PrefetchHooks Function({
        bool listingExtraFeesRefs,
        bool listingSourcesRefs,
        bool listingAppliancesRefs,
        bool listingProsRefs,
        bool listingConsRefs,
        bool mediaItemsRefs,
        bool listingGroupsRefs,
      })
    >;
typedef $$ListingExtraFeesTableCreateCompanionBuilder =
    ListingExtraFeesCompanion Function({
      Value<int> id,
      required int listingId,
      required int position,
      required String name,
      Value<double?> amount,
      Value<FeePeriod?> period,
    });
typedef $$ListingExtraFeesTableUpdateCompanionBuilder =
    ListingExtraFeesCompanion Function({
      Value<int> id,
      Value<int> listingId,
      Value<int> position,
      Value<String> name,
      Value<double?> amount,
      Value<FeePeriod?> period,
    });

final class $$ListingExtraFeesTableReferences
    extends
        BaseReferences<_$AppDatabase, $ListingExtraFeesTable, ListingExtraFee> {
  $$ListingExtraFeesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ListingsTable _listingIdTable(_$AppDatabase db) =>
      db.listings.createAlias('listing_extra_fees__listing_id__listings__id');

  $$ListingsTableProcessedTableManager get listingId {
    final $_column = $_itemColumn<int>('listing_id')!;

    final manager = $$ListingsTableTableManager(
      $_db,
      $_db.listings,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_listingIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ListingExtraFeesTableFilterComposer
    extends Composer<_$AppDatabase, $ListingExtraFeesTable> {
  $$ListingExtraFeesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<FeePeriod?, FeePeriod, String> get period =>
      $composableBuilder(
        column: $table.period,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  $$ListingsTableFilterComposer get listingId {
    final $$ListingsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.listingId,
      referencedTable: $db.listings,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListingsTableFilterComposer(
            $db: $db,
            $table: $db.listings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ListingExtraFeesTableOrderingComposer
    extends Composer<_$AppDatabase, $ListingExtraFeesTable> {
  $$ListingExtraFeesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get period => $composableBuilder(
    column: $table.period,
    builder: (column) => ColumnOrderings(column),
  );

  $$ListingsTableOrderingComposer get listingId {
    final $$ListingsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.listingId,
      referencedTable: $db.listings,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListingsTableOrderingComposer(
            $db: $db,
            $table: $db.listings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ListingExtraFeesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ListingExtraFeesTable> {
  $$ListingExtraFeesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumnWithTypeConverter<FeePeriod?, String> get period =>
      $composableBuilder(column: $table.period, builder: (column) => column);

  $$ListingsTableAnnotationComposer get listingId {
    final $$ListingsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.listingId,
      referencedTable: $db.listings,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListingsTableAnnotationComposer(
            $db: $db,
            $table: $db.listings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ListingExtraFeesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ListingExtraFeesTable,
          ListingExtraFee,
          $$ListingExtraFeesTableFilterComposer,
          $$ListingExtraFeesTableOrderingComposer,
          $$ListingExtraFeesTableAnnotationComposer,
          $$ListingExtraFeesTableCreateCompanionBuilder,
          $$ListingExtraFeesTableUpdateCompanionBuilder,
          (ListingExtraFee, $$ListingExtraFeesTableReferences),
          ListingExtraFee,
          PrefetchHooks Function({bool listingId})
        > {
  $$ListingExtraFeesTableTableManager(
    _$AppDatabase db,
    $ListingExtraFeesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ListingExtraFeesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ListingExtraFeesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ListingExtraFeesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> listingId = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<double?> amount = const Value.absent(),
                Value<FeePeriod?> period = const Value.absent(),
              }) => ListingExtraFeesCompanion(
                id: id,
                listingId: listingId,
                position: position,
                name: name,
                amount: amount,
                period: period,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int listingId,
                required int position,
                required String name,
                Value<double?> amount = const Value.absent(),
                Value<FeePeriod?> period = const Value.absent(),
              }) => ListingExtraFeesCompanion.insert(
                id: id,
                listingId: listingId,
                position: position,
                name: name,
                amount: amount,
                period: period,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ListingExtraFeesTable, ListingExtraFee>(table),
                  $$ListingExtraFeesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({listingId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (listingId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.listingId,
                        referencedTable: $$ListingExtraFeesTableReferences
                            ._listingIdTable(db),
                        referencedColumn: $$ListingExtraFeesTableReferences
                            ._listingIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ListingExtraFeesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ListingExtraFeesTable,
      ListingExtraFee,
      $$ListingExtraFeesTableFilterComposer,
      $$ListingExtraFeesTableOrderingComposer,
      $$ListingExtraFeesTableAnnotationComposer,
      $$ListingExtraFeesTableCreateCompanionBuilder,
      $$ListingExtraFeesTableUpdateCompanionBuilder,
      (ListingExtraFee, $$ListingExtraFeesTableReferences),
      ListingExtraFee,
      PrefetchHooks Function({bool listingId})
    >;
typedef $$ListingSourcesTableCreateCompanionBuilder =
    ListingSourcesCompanion Function({
      Value<int> id,
      required int listingId,
      required int position,
      Value<String?> platform,
      Value<String?> linkOrNote,
    });
typedef $$ListingSourcesTableUpdateCompanionBuilder =
    ListingSourcesCompanion Function({
      Value<int> id,
      Value<int> listingId,
      Value<int> position,
      Value<String?> platform,
      Value<String?> linkOrNote,
    });

final class $$ListingSourcesTableReferences
    extends BaseReferences<_$AppDatabase, $ListingSourcesTable, ListingSource> {
  $$ListingSourcesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ListingsTable _listingIdTable(_$AppDatabase db) =>
      db.listings.createAlias('listing_sources__listing_id__listings__id');

  $$ListingsTableProcessedTableManager get listingId {
    final $_column = $_itemColumn<int>('listing_id')!;

    final manager = $$ListingsTableTableManager(
      $_db,
      $_db.listings,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_listingIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ListingSourcesTableFilterComposer
    extends Composer<_$AppDatabase, $ListingSourcesTable> {
  $$ListingSourcesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get platform => $composableBuilder(
    column: $table.platform,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get linkOrNote => $composableBuilder(
    column: $table.linkOrNote,
    builder: (column) => ColumnFilters(column),
  );

  $$ListingsTableFilterComposer get listingId {
    final $$ListingsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.listingId,
      referencedTable: $db.listings,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListingsTableFilterComposer(
            $db: $db,
            $table: $db.listings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ListingSourcesTableOrderingComposer
    extends Composer<_$AppDatabase, $ListingSourcesTable> {
  $$ListingSourcesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get platform => $composableBuilder(
    column: $table.platform,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get linkOrNote => $composableBuilder(
    column: $table.linkOrNote,
    builder: (column) => ColumnOrderings(column),
  );

  $$ListingsTableOrderingComposer get listingId {
    final $$ListingsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.listingId,
      referencedTable: $db.listings,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListingsTableOrderingComposer(
            $db: $db,
            $table: $db.listings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ListingSourcesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ListingSourcesTable> {
  $$ListingSourcesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<String> get platform =>
      $composableBuilder(column: $table.platform, builder: (column) => column);

  GeneratedColumn<String> get linkOrNote => $composableBuilder(
    column: $table.linkOrNote,
    builder: (column) => column,
  );

  $$ListingsTableAnnotationComposer get listingId {
    final $$ListingsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.listingId,
      referencedTable: $db.listings,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListingsTableAnnotationComposer(
            $db: $db,
            $table: $db.listings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ListingSourcesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ListingSourcesTable,
          ListingSource,
          $$ListingSourcesTableFilterComposer,
          $$ListingSourcesTableOrderingComposer,
          $$ListingSourcesTableAnnotationComposer,
          $$ListingSourcesTableCreateCompanionBuilder,
          $$ListingSourcesTableUpdateCompanionBuilder,
          (ListingSource, $$ListingSourcesTableReferences),
          ListingSource,
          PrefetchHooks Function({bool listingId})
        > {
  $$ListingSourcesTableTableManager(
    _$AppDatabase db,
    $ListingSourcesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ListingSourcesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ListingSourcesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ListingSourcesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> listingId = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<String?> platform = const Value.absent(),
                Value<String?> linkOrNote = const Value.absent(),
              }) => ListingSourcesCompanion(
                id: id,
                listingId: listingId,
                position: position,
                platform: platform,
                linkOrNote: linkOrNote,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int listingId,
                required int position,
                Value<String?> platform = const Value.absent(),
                Value<String?> linkOrNote = const Value.absent(),
              }) => ListingSourcesCompanion.insert(
                id: id,
                listingId: listingId,
                position: position,
                platform: platform,
                linkOrNote: linkOrNote,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ListingSourcesTable, ListingSource>(table),
                  $$ListingSourcesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({listingId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (listingId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.listingId,
                        referencedTable: $$ListingSourcesTableReferences
                            ._listingIdTable(db),
                        referencedColumn: $$ListingSourcesTableReferences
                            ._listingIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ListingSourcesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ListingSourcesTable,
      ListingSource,
      $$ListingSourcesTableFilterComposer,
      $$ListingSourcesTableOrderingComposer,
      $$ListingSourcesTableAnnotationComposer,
      $$ListingSourcesTableCreateCompanionBuilder,
      $$ListingSourcesTableUpdateCompanionBuilder,
      (ListingSource, $$ListingSourcesTableReferences),
      ListingSource,
      PrefetchHooks Function({bool listingId})
    >;
typedef $$ListingAppliancesTableCreateCompanionBuilder =
    ListingAppliancesCompanion Function({
      Value<int> id,
      required int listingId,
      required int position,
      required String name,
      required int quantity,
    });
typedef $$ListingAppliancesTableUpdateCompanionBuilder =
    ListingAppliancesCompanion Function({
      Value<int> id,
      Value<int> listingId,
      Value<int> position,
      Value<String> name,
      Value<int> quantity,
    });

final class $$ListingAppliancesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ListingAppliancesTable,
          ListingAppliance
        > {
  $$ListingAppliancesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ListingsTable _listingIdTable(_$AppDatabase db) =>
      db.listings.createAlias('listing_appliances__listing_id__listings__id');

  $$ListingsTableProcessedTableManager get listingId {
    final $_column = $_itemColumn<int>('listing_id')!;

    final manager = $$ListingsTableTableManager(
      $_db,
      $_db.listings,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_listingIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ListingAppliancesTableFilterComposer
    extends Composer<_$AppDatabase, $ListingAppliancesTable> {
  $$ListingAppliancesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  $$ListingsTableFilterComposer get listingId {
    final $$ListingsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.listingId,
      referencedTable: $db.listings,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListingsTableFilterComposer(
            $db: $db,
            $table: $db.listings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ListingAppliancesTableOrderingComposer
    extends Composer<_$AppDatabase, $ListingAppliancesTable> {
  $$ListingAppliancesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  $$ListingsTableOrderingComposer get listingId {
    final $$ListingsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.listingId,
      referencedTable: $db.listings,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListingsTableOrderingComposer(
            $db: $db,
            $table: $db.listings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ListingAppliancesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ListingAppliancesTable> {
  $$ListingAppliancesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  $$ListingsTableAnnotationComposer get listingId {
    final $$ListingsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.listingId,
      referencedTable: $db.listings,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListingsTableAnnotationComposer(
            $db: $db,
            $table: $db.listings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ListingAppliancesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ListingAppliancesTable,
          ListingAppliance,
          $$ListingAppliancesTableFilterComposer,
          $$ListingAppliancesTableOrderingComposer,
          $$ListingAppliancesTableAnnotationComposer,
          $$ListingAppliancesTableCreateCompanionBuilder,
          $$ListingAppliancesTableUpdateCompanionBuilder,
          (ListingAppliance, $$ListingAppliancesTableReferences),
          ListingAppliance,
          PrefetchHooks Function({bool listingId})
        > {
  $$ListingAppliancesTableTableManager(
    _$AppDatabase db,
    $ListingAppliancesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ListingAppliancesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ListingAppliancesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ListingAppliancesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> listingId = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> quantity = const Value.absent(),
              }) => ListingAppliancesCompanion(
                id: id,
                listingId: listingId,
                position: position,
                name: name,
                quantity: quantity,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int listingId,
                required int position,
                required String name,
                required int quantity,
              }) => ListingAppliancesCompanion.insert(
                id: id,
                listingId: listingId,
                position: position,
                name: name,
                quantity: quantity,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ListingAppliancesTable, ListingAppliance>(table),
                  $$ListingAppliancesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({listingId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (listingId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.listingId,
                        referencedTable: $$ListingAppliancesTableReferences
                            ._listingIdTable(db),
                        referencedColumn: $$ListingAppliancesTableReferences
                            ._listingIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ListingAppliancesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ListingAppliancesTable,
      ListingAppliance,
      $$ListingAppliancesTableFilterComposer,
      $$ListingAppliancesTableOrderingComposer,
      $$ListingAppliancesTableAnnotationComposer,
      $$ListingAppliancesTableCreateCompanionBuilder,
      $$ListingAppliancesTableUpdateCompanionBuilder,
      (ListingAppliance, $$ListingAppliancesTableReferences),
      ListingAppliance,
      PrefetchHooks Function({bool listingId})
    >;
typedef $$ListingProsTableCreateCompanionBuilder =
    ListingProsCompanion Function({
      Value<int> id,
      required int listingId,
      required int position,
      required String content,
    });
typedef $$ListingProsTableUpdateCompanionBuilder =
    ListingProsCompanion Function({
      Value<int> id,
      Value<int> listingId,
      Value<int> position,
      Value<String> content,
    });

final class $$ListingProsTableReferences
    extends BaseReferences<_$AppDatabase, $ListingProsTable, ListingPro> {
  $$ListingProsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ListingsTable _listingIdTable(_$AppDatabase db) =>
      db.listings.createAlias('listing_pros__listing_id__listings__id');

  $$ListingsTableProcessedTableManager get listingId {
    final $_column = $_itemColumn<int>('listing_id')!;

    final manager = $$ListingsTableTableManager(
      $_db,
      $_db.listings,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_listingIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ListingProsTableFilterComposer
    extends Composer<_$AppDatabase, $ListingProsTable> {
  $$ListingProsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnFilters(column),
  );

  $$ListingsTableFilterComposer get listingId {
    final $$ListingsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.listingId,
      referencedTable: $db.listings,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListingsTableFilterComposer(
            $db: $db,
            $table: $db.listings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ListingProsTableOrderingComposer
    extends Composer<_$AppDatabase, $ListingProsTable> {
  $$ListingProsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnOrderings(column),
  );

  $$ListingsTableOrderingComposer get listingId {
    final $$ListingsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.listingId,
      referencedTable: $db.listings,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListingsTableOrderingComposer(
            $db: $db,
            $table: $db.listings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ListingProsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ListingProsTable> {
  $$ListingProsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<String> get content =>
      $composableBuilder(column: $table.content, builder: (column) => column);

  $$ListingsTableAnnotationComposer get listingId {
    final $$ListingsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.listingId,
      referencedTable: $db.listings,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListingsTableAnnotationComposer(
            $db: $db,
            $table: $db.listings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ListingProsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ListingProsTable,
          ListingPro,
          $$ListingProsTableFilterComposer,
          $$ListingProsTableOrderingComposer,
          $$ListingProsTableAnnotationComposer,
          $$ListingProsTableCreateCompanionBuilder,
          $$ListingProsTableUpdateCompanionBuilder,
          (ListingPro, $$ListingProsTableReferences),
          ListingPro,
          PrefetchHooks Function({bool listingId})
        > {
  $$ListingProsTableTableManager(_$AppDatabase db, $ListingProsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ListingProsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ListingProsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ListingProsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> listingId = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<String> content = const Value.absent(),
              }) => ListingProsCompanion(
                id: id,
                listingId: listingId,
                position: position,
                content: content,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int listingId,
                required int position,
                required String content,
              }) => ListingProsCompanion.insert(
                id: id,
                listingId: listingId,
                position: position,
                content: content,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ListingProsTable, ListingPro>(table),
                  $$ListingProsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({listingId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (listingId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.listingId,
                        referencedTable: $$ListingProsTableReferences
                            ._listingIdTable(db),
                        referencedColumn: $$ListingProsTableReferences
                            ._listingIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ListingProsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ListingProsTable,
      ListingPro,
      $$ListingProsTableFilterComposer,
      $$ListingProsTableOrderingComposer,
      $$ListingProsTableAnnotationComposer,
      $$ListingProsTableCreateCompanionBuilder,
      $$ListingProsTableUpdateCompanionBuilder,
      (ListingPro, $$ListingProsTableReferences),
      ListingPro,
      PrefetchHooks Function({bool listingId})
    >;
typedef $$ListingConsTableCreateCompanionBuilder =
    ListingConsCompanion Function({
      Value<int> id,
      required int listingId,
      required int position,
      required String content,
    });
typedef $$ListingConsTableUpdateCompanionBuilder =
    ListingConsCompanion Function({
      Value<int> id,
      Value<int> listingId,
      Value<int> position,
      Value<String> content,
    });

final class $$ListingConsTableReferences
    extends BaseReferences<_$AppDatabase, $ListingConsTable, ListingCon> {
  $$ListingConsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ListingsTable _listingIdTable(_$AppDatabase db) =>
      db.listings.createAlias('listing_cons__listing_id__listings__id');

  $$ListingsTableProcessedTableManager get listingId {
    final $_column = $_itemColumn<int>('listing_id')!;

    final manager = $$ListingsTableTableManager(
      $_db,
      $_db.listings,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_listingIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ListingConsTableFilterComposer
    extends Composer<_$AppDatabase, $ListingConsTable> {
  $$ListingConsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnFilters(column),
  );

  $$ListingsTableFilterComposer get listingId {
    final $$ListingsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.listingId,
      referencedTable: $db.listings,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListingsTableFilterComposer(
            $db: $db,
            $table: $db.listings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ListingConsTableOrderingComposer
    extends Composer<_$AppDatabase, $ListingConsTable> {
  $$ListingConsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnOrderings(column),
  );

  $$ListingsTableOrderingComposer get listingId {
    final $$ListingsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.listingId,
      referencedTable: $db.listings,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListingsTableOrderingComposer(
            $db: $db,
            $table: $db.listings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ListingConsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ListingConsTable> {
  $$ListingConsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<String> get content =>
      $composableBuilder(column: $table.content, builder: (column) => column);

  $$ListingsTableAnnotationComposer get listingId {
    final $$ListingsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.listingId,
      referencedTable: $db.listings,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListingsTableAnnotationComposer(
            $db: $db,
            $table: $db.listings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ListingConsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ListingConsTable,
          ListingCon,
          $$ListingConsTableFilterComposer,
          $$ListingConsTableOrderingComposer,
          $$ListingConsTableAnnotationComposer,
          $$ListingConsTableCreateCompanionBuilder,
          $$ListingConsTableUpdateCompanionBuilder,
          (ListingCon, $$ListingConsTableReferences),
          ListingCon,
          PrefetchHooks Function({bool listingId})
        > {
  $$ListingConsTableTableManager(_$AppDatabase db, $ListingConsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ListingConsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ListingConsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ListingConsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> listingId = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<String> content = const Value.absent(),
              }) => ListingConsCompanion(
                id: id,
                listingId: listingId,
                position: position,
                content: content,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int listingId,
                required int position,
                required String content,
              }) => ListingConsCompanion.insert(
                id: id,
                listingId: listingId,
                position: position,
                content: content,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ListingConsTable, ListingCon>(table),
                  $$ListingConsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({listingId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (listingId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.listingId,
                        referencedTable: $$ListingConsTableReferences
                            ._listingIdTable(db),
                        referencedColumn: $$ListingConsTableReferences
                            ._listingIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ListingConsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ListingConsTable,
      ListingCon,
      $$ListingConsTableFilterComposer,
      $$ListingConsTableOrderingComposer,
      $$ListingConsTableAnnotationComposer,
      $$ListingConsTableCreateCompanionBuilder,
      $$ListingConsTableUpdateCompanionBuilder,
      (ListingCon, $$ListingConsTableReferences),
      ListingCon,
      PrefetchHooks Function({bool listingId})
    >;
typedef $$MediaItemsTableCreateCompanionBuilder = MediaItemsCompanion Function({
  Value<int> id,
  required int listingId,
  required int position,
  required MediaKind kind,
  required String relativePath,
  Value<String?> thumbnailRelativePath,
  Value<bool> isCover,
  Value<List<SpaceTag>?> spaceTags,
  required DateTime createdAt,
});
typedef $$MediaItemsTableUpdateCompanionBuilder = MediaItemsCompanion Function({
  Value<int> id,
  Value<int> listingId,
  Value<int> position,
  Value<MediaKind> kind,
  Value<String> relativePath,
  Value<String?> thumbnailRelativePath,
  Value<bool> isCover,
  Value<List<SpaceTag>?> spaceTags,
  Value<DateTime> createdAt,
});

final class $$MediaItemsTableReferences
    extends BaseReferences<_$AppDatabase, $MediaItemsTable, MediaItem> {
  $$MediaItemsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ListingsTable _listingIdTable(_$AppDatabase db) =>
      db.listings.createAlias('media_items__listing_id__listings__id');

  $$ListingsTableProcessedTableManager get listingId {
    final $_column = $_itemColumn<int>('listing_id')!;

    final manager = $$ListingsTableTableManager(
      $_db,
      $_db.listings,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_listingIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$MediaItemsTableFilterComposer
    extends Composer<_$AppDatabase, $MediaItemsTable> {
  $$MediaItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<MediaKind, MediaKind, String> get kind =>
      $composableBuilder(
        column: $table.kind,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get relativePath => $composableBuilder(
    column: $table.relativePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get thumbnailRelativePath => $composableBuilder(
    column: $table.thumbnailRelativePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCover => $composableBuilder(
    column: $table.isCover,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<SpaceTag>?, List<SpaceTag>, String>
  get spaceTags => $composableBuilder(
    column: $table.spaceTags,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ListingsTableFilterComposer get listingId {
    final $$ListingsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.listingId,
      referencedTable: $db.listings,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListingsTableFilterComposer(
            $db: $db,
            $table: $db.listings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MediaItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $MediaItemsTable> {
  $$MediaItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get relativePath => $composableBuilder(
    column: $table.relativePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get thumbnailRelativePath => $composableBuilder(
    column: $table.thumbnailRelativePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCover => $composableBuilder(
    column: $table.isCover,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get spaceTags => $composableBuilder(
    column: $table.spaceTags,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ListingsTableOrderingComposer get listingId {
    final $$ListingsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.listingId,
      referencedTable: $db.listings,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListingsTableOrderingComposer(
            $db: $db,
            $table: $db.listings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MediaItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MediaItemsTable> {
  $$MediaItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumnWithTypeConverter<MediaKind, String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get relativePath => $composableBuilder(
    column: $table.relativePath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get thumbnailRelativePath => $composableBuilder(
    column: $table.thumbnailRelativePath,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isCover =>
      $composableBuilder(column: $table.isCover, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<SpaceTag>?, String> get spaceTags =>
      $composableBuilder(column: $table.spaceTags, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$ListingsTableAnnotationComposer get listingId {
    final $$ListingsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.listingId,
      referencedTable: $db.listings,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListingsTableAnnotationComposer(
            $db: $db,
            $table: $db.listings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MediaItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MediaItemsTable,
          MediaItem,
          $$MediaItemsTableFilterComposer,
          $$MediaItemsTableOrderingComposer,
          $$MediaItemsTableAnnotationComposer,
          $$MediaItemsTableCreateCompanionBuilder,
          $$MediaItemsTableUpdateCompanionBuilder,
          (MediaItem, $$MediaItemsTableReferences),
          MediaItem,
          PrefetchHooks Function({bool listingId})
        > {
  $$MediaItemsTableTableManager(_$AppDatabase db, $MediaItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MediaItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MediaItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MediaItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> listingId = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<MediaKind> kind = const Value.absent(),
                Value<String> relativePath = const Value.absent(),
                Value<String?> thumbnailRelativePath = const Value.absent(),
                Value<bool> isCover = const Value.absent(),
                Value<List<SpaceTag>?> spaceTags = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => MediaItemsCompanion(
                id: id,
                listingId: listingId,
                position: position,
                kind: kind,
                relativePath: relativePath,
                thumbnailRelativePath: thumbnailRelativePath,
                isCover: isCover,
                spaceTags: spaceTags,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int listingId,
                required int position,
                required MediaKind kind,
                required String relativePath,
                Value<String?> thumbnailRelativePath = const Value.absent(),
                Value<bool> isCover = const Value.absent(),
                Value<List<SpaceTag>?> spaceTags = const Value.absent(),
                required DateTime createdAt,
              }) => MediaItemsCompanion.insert(
                id: id,
                listingId: listingId,
                position: position,
                kind: kind,
                relativePath: relativePath,
                thumbnailRelativePath: thumbnailRelativePath,
                isCover: isCover,
                spaceTags: spaceTags,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MediaItemsTable, MediaItem>(table),
                  $$MediaItemsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({listingId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (listingId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.listingId,
                        referencedTable: $$MediaItemsTableReferences
                            ._listingIdTable(db),
                        referencedColumn: $$MediaItemsTableReferences
                            ._listingIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$MediaItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MediaItemsTable,
      MediaItem,
      $$MediaItemsTableFilterComposer,
      $$MediaItemsTableOrderingComposer,
      $$MediaItemsTableAnnotationComposer,
      $$MediaItemsTableCreateCompanionBuilder,
      $$MediaItemsTableUpdateCompanionBuilder,
      (MediaItem, $$MediaItemsTableReferences),
      MediaItem,
      PrefetchHooks Function({bool listingId})
    >;
typedef $$GroupsTableCreateCompanionBuilder = GroupsCompanion Function({
  Value<int> id,
  required String name,
  required DateTime createdAt,
});
typedef $$GroupsTableUpdateCompanionBuilder = GroupsCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<DateTime> createdAt,
});

final class $$GroupsTableReferences
    extends BaseReferences<_$AppDatabase, $GroupsTable, Group> {
  $$GroupsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$ListingGroupsTable, List<ListingGroup>>
  _listingGroupsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.listingGroups,
    aliasName: 'groups__id__listing_groups__group_id',
  );

  $$ListingGroupsTableProcessedTableManager get listingGroupsRefs {
    final manager = $$ListingGroupsTableTableManager(
      $_db,
      $_db.listingGroups,
    ).filter((f) => f.groupId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_listingGroupsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$GroupsTableFilterComposer
    extends Composer<_$AppDatabase, $GroupsTable> {
  $$GroupsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> listingGroupsRefs(
    Expression<bool> Function($$ListingGroupsTableFilterComposer f) f,
  ) {
    final $$ListingGroupsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.listingGroups,
      getReferencedColumn: (t) => t.groupId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListingGroupsTableFilterComposer(
            $db: $db,
            $table: $db.listingGroups,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$GroupsTableOrderingComposer
    extends Composer<_$AppDatabase, $GroupsTable> {
  $$GroupsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$GroupsTableAnnotationComposer
    extends Composer<_$AppDatabase, $GroupsTable> {
  $$GroupsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> listingGroupsRefs<T extends Object>(
    Expression<T> Function($$ListingGroupsTableAnnotationComposer a) f,
  ) {
    final $$ListingGroupsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.listingGroups,
      getReferencedColumn: (t) => t.groupId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListingGroupsTableAnnotationComposer(
            $db: $db,
            $table: $db.listingGroups,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$GroupsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $GroupsTable,
          Group,
          $$GroupsTableFilterComposer,
          $$GroupsTableOrderingComposer,
          $$GroupsTableAnnotationComposer,
          $$GroupsTableCreateCompanionBuilder,
          $$GroupsTableUpdateCompanionBuilder,
          (Group, $$GroupsTableReferences),
          Group,
          PrefetchHooks Function({bool listingGroupsRefs})
        > {
  $$GroupsTableTableManager(_$AppDatabase db, $GroupsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GroupsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GroupsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GroupsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) => GroupsCompanion(id: id, name: name, createdAt: createdAt),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required DateTime createdAt,
              }) => GroupsCompanion.insert(
                id: id,
                name: name,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$GroupsTable, Group>(table),
                  $$GroupsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({listingGroupsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (listingGroupsRefs) db.listingGroups,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (listingGroupsRefs)
                    await $_getPrefetchedDataByColumns<
                      Group,
                      $GroupsTable,
                      ListingGroup,
                      $ListingGroupsTable
                    >(
                      currentTable: table,
                      referencedTable: $$GroupsTableReferences
                          ._listingGroupsRefsTable(db),
                      managerFromTypedResult: (p0) => $$GroupsTableReferences(
                        db,
                        table,
                        p0,
                      ).listingGroupsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'group_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$GroupsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $GroupsTable,
      Group,
      $$GroupsTableFilterComposer,
      $$GroupsTableOrderingComposer,
      $$GroupsTableAnnotationComposer,
      $$GroupsTableCreateCompanionBuilder,
      $$GroupsTableUpdateCompanionBuilder,
      (Group, $$GroupsTableReferences),
      Group,
      PrefetchHooks Function({bool listingGroupsRefs})
    >;
typedef $$ListingGroupsTableCreateCompanionBuilder =
    ListingGroupsCompanion Function({
      Value<int> id,
      required int listingId,
      required int groupId,
    });
typedef $$ListingGroupsTableUpdateCompanionBuilder =
    ListingGroupsCompanion Function({
      Value<int> id,
      Value<int> listingId,
      Value<int> groupId,
    });

final class $$ListingGroupsTableReferences
    extends BaseReferences<_$AppDatabase, $ListingGroupsTable, ListingGroup> {
  $$ListingGroupsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ListingsTable _listingIdTable(_$AppDatabase db) =>
      db.listings.createAlias('listing_groups__listing_id__listings__id');

  $$ListingsTableProcessedTableManager get listingId {
    final $_column = $_itemColumn<int>('listing_id')!;

    final manager = $$ListingsTableTableManager(
      $_db,
      $_db.listings,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_listingIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $GroupsTable _groupIdTable(_$AppDatabase db) =>
      db.groups.createAlias('listing_groups__group_id__groups__id');

  $$GroupsTableProcessedTableManager get groupId {
    final $_column = $_itemColumn<int>('group_id')!;

    final manager = $$GroupsTableTableManager(
      $_db,
      $_db.groups,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_groupIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ListingGroupsTableFilterComposer
    extends Composer<_$AppDatabase, $ListingGroupsTable> {
  $$ListingGroupsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  $$ListingsTableFilterComposer get listingId {
    final $$ListingsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.listingId,
      referencedTable: $db.listings,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListingsTableFilterComposer(
            $db: $db,
            $table: $db.listings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$GroupsTableFilterComposer get groupId {
    final $$GroupsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.groupId,
      referencedTable: $db.groups,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GroupsTableFilterComposer(
            $db: $db,
            $table: $db.groups,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ListingGroupsTableOrderingComposer
    extends Composer<_$AppDatabase, $ListingGroupsTable> {
  $$ListingGroupsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  $$ListingsTableOrderingComposer get listingId {
    final $$ListingsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.listingId,
      referencedTable: $db.listings,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListingsTableOrderingComposer(
            $db: $db,
            $table: $db.listings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$GroupsTableOrderingComposer get groupId {
    final $$GroupsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.groupId,
      referencedTable: $db.groups,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GroupsTableOrderingComposer(
            $db: $db,
            $table: $db.groups,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ListingGroupsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ListingGroupsTable> {
  $$ListingGroupsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  $$ListingsTableAnnotationComposer get listingId {
    final $$ListingsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.listingId,
      referencedTable: $db.listings,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListingsTableAnnotationComposer(
            $db: $db,
            $table: $db.listings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$GroupsTableAnnotationComposer get groupId {
    final $$GroupsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.groupId,
      referencedTable: $db.groups,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GroupsTableAnnotationComposer(
            $db: $db,
            $table: $db.groups,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ListingGroupsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ListingGroupsTable,
          ListingGroup,
          $$ListingGroupsTableFilterComposer,
          $$ListingGroupsTableOrderingComposer,
          $$ListingGroupsTableAnnotationComposer,
          $$ListingGroupsTableCreateCompanionBuilder,
          $$ListingGroupsTableUpdateCompanionBuilder,
          (ListingGroup, $$ListingGroupsTableReferences),
          ListingGroup,
          PrefetchHooks Function({bool listingId, bool groupId})
        > {
  $$ListingGroupsTableTableManager(_$AppDatabase db, $ListingGroupsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ListingGroupsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ListingGroupsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ListingGroupsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> listingId = const Value.absent(),
                Value<int> groupId = const Value.absent(),
              }) => ListingGroupsCompanion(
                id: id,
                listingId: listingId,
                groupId: groupId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int listingId,
                required int groupId,
              }) => ListingGroupsCompanion.insert(
                id: id,
                listingId: listingId,
                groupId: groupId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ListingGroupsTable, ListingGroup>(table),
                  $$ListingGroupsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({listingId = false, groupId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (listingId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.listingId,
                        referencedTable: $$ListingGroupsTableReferences
                            ._listingIdTable(db),
                        referencedColumn: $$ListingGroupsTableReferences
                            ._listingIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (groupId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.groupId,
                        referencedTable: $$ListingGroupsTableReferences
                            ._groupIdTable(db),
                        referencedColumn: $$ListingGroupsTableReferences
                            ._groupIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ListingGroupsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ListingGroupsTable,
      ListingGroup,
      $$ListingGroupsTableFilterComposer,
      $$ListingGroupsTableOrderingComposer,
      $$ListingGroupsTableAnnotationComposer,
      $$ListingGroupsTableCreateCompanionBuilder,
      $$ListingGroupsTableUpdateCompanionBuilder,
      (ListingGroup, $$ListingGroupsTableReferences),
      ListingGroup,
      PrefetchHooks Function({bool listingId, bool groupId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ListingsTableTableManager get listings =>
      $$ListingsTableTableManager(_db, _db.listings);
  $$ListingExtraFeesTableTableManager get listingExtraFees =>
      $$ListingExtraFeesTableTableManager(_db, _db.listingExtraFees);
  $$ListingSourcesTableTableManager get listingSources =>
      $$ListingSourcesTableTableManager(_db, _db.listingSources);
  $$ListingAppliancesTableTableManager get listingAppliances =>
      $$ListingAppliancesTableTableManager(_db, _db.listingAppliances);
  $$ListingProsTableTableManager get listingPros =>
      $$ListingProsTableTableManager(_db, _db.listingPros);
  $$ListingConsTableTableManager get listingCons =>
      $$ListingConsTableTableManager(_db, _db.listingCons);
  $$MediaItemsTableTableManager get mediaItems =>
      $$MediaItemsTableTableManager(_db, _db.mediaItems);
  $$GroupsTableTableManager get groups =>
      $$GroupsTableTableManager(_db, _db.groups);
  $$ListingGroupsTableTableManager get listingGroups =>
      $$ListingGroupsTableTableManager(_db, _db.listingGroups);
}
