import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:roost/data/database/app_database.dart';
import 'package:roost/data/media/media_file_store.dart';
import 'package:roost/data/repositories/listing_repository.dart';

/// 应用用的数据库；测试里换成内存数据库。
final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final database = AppDatabase.defaults();
  ref.onDispose(database.close);
  return database;
});

final listingRepositoryProvider = Provider<ListingRepository>(
  (ref) => ListingRepository(ref.watch(appDatabaseProvider)),
);

/// 媒体文件在沙盒里的位置；测试里换成临时目录。
final mediaFileStoreProvider = Provider<MediaFileStore>(
  (ref) => MediaFileStore(getApplicationDocumentsDirectory),
);

/// 全部房源，最近更新的在前。
final listingsProvider = StreamProvider<List<Listing>>(
  (ref) => ref.watch(listingRepositoryProvider).watchListings(),
);

/// 全部分组，按名称排序。
final groupsProvider = StreamProvider<List<Group>>(
  (ref) => ref.watch(listingRepositoryProvider).watchGroups(),
);

/// 全部房源与分组的关联，用于按分组筛选房源列表。
final listingGroupLinksProvider = StreamProvider<List<ListingGroup>>(
  (ref) => ref.watch(listingRepositoryProvider).watchListingGroups(),
);
