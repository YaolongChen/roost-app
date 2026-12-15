import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:roost/data/database/converters.dart';
import 'package:roost/data/database/tables.dart';
import 'package:roost/domain/listing_enums.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    Listings,
    ListingExtraFees,
    ListingSources,
    ListingAppliances,
    ListingPros,
    ListingCons,
    MediaItems,
    Groups,
    ListingGroups,
  ],
)
class AppDatabase extends _$AppDatabase {
  /// 传入任意 drift 连接，测试里用内存数据库。
  AppDatabase(super.e);

  /// 应用里的默认连接：数据库文件放在应用文档目录。
  AppDatabase.defaults() : super(driftDatabase(name: 'roost'));

  @override
  int get schemaVersion => 1;
}
