import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:roost/data/backup/backup_platform.dart';
import 'package:roost/data/backup/backup_service.dart';
import 'package:roost/data/database/app_database.dart';
import 'package:roost/data/location/geolocator_location_service.dart';
import 'package:roost/data/location/location_service.dart';
import 'package:roost/data/location/reverse_geocoder.dart';
import 'package:roost/data/location/tianditu_reverse_geocoder.dart';
import 'package:roost/data/media/image_picker_media_source.dart';
import 'package:roost/data/media/media_file_store.dart';
import 'package:roost/data/media/media_importer.dart';
import 'package:roost/data/media/media_source.dart';
import 'package:roost/data/media/video_thumbnailer.dart';
import 'package:roost/data/repositories/listing_repository.dart';
import 'package:roost/domain/listing_comparison.dart';
import 'package:roost/domain/listing_query.dart';
import 'package:roost/domain/recent_field_values.dart';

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

/// 拍照、录像和相册选择的平台边缘；测试里换成假实现。
final mediaSourceProvider = Provider<MediaSource>(
  (ref) => ImagePickerMediaSource(),
);

/// 视频首帧缩略图的平台边缘；测试里换成假实现。
final videoThumbnailerProvider = Provider<VideoThumbnailer>(
  (ref) => const FcVideoThumbnailer(),
);

/// 把选到的媒体复制进沙盒，并给视频生成首帧缩略图。
final mediaImporterProvider = Provider<MediaImporter>(
  (ref) => MediaImporter(
    ref.watch(mediaFileStoreProvider),
    ref.watch(videoThumbnailerProvider),
  ),
);

/// 备份 ZIP 的生成与导入。
final backupServiceProvider = Provider<BackupService>(
  (ref) => BackupService(
    ref.watch(appDatabaseProvider),
    ref.watch(mediaFileStoreProvider),
  ),
);

/// 选择备份 ZIP 的平台边缘；测试里换成假实现。
final backupFilePickerProvider = Provider<BackupFilePicker>(
  (ref) => const FilePickerBackupFilePicker(),
);

/// 保存导出 ZIP 临时文件的平台边缘；测试里换成假实现。
final backupTempFileWriterProvider = Provider<BackupTempFileWriter>(
  (ref) => const PathProviderBackupTempFileWriter(),
);

/// 调起系统分享面板的平台边缘；测试里换成假实现。
final backupSharerProvider = Provider<BackupSharer>(
  (ref) => const SharePlusBackupSharer(),
);

/// 房源列表当前的查询条件：搜索词、排序和筛选。
class ListingQueryNotifier extends Notifier<ListingQuery> {
  @override
  ListingQuery build() => const ListingQuery();

  /// 按当前条件改出一个新的查询条件。
  void update(ListingQuery Function(ListingQuery query) change) {
    state = change(state);
  }
}

final listingQueryProvider =
    NotifierProvider<ListingQueryNotifier, ListingQuery>(
      ListingQueryNotifier.new,
    );

/// 当前生效的查询条件：分组筛选里已经删掉的分组 id 会被剔除。
final effectiveListingQueryProvider = Provider<ListingQuery>((ref) {
  final query = ref.watch(listingQueryProvider);
  final groups = ref.watch(groupsProvider).value ?? const <Group>[];
  final retained = query.groups.retainingGroups({
    for (final group in groups) group.id,
  });
  return identical(retained, query.groups)
      ? query
      : query.copyWith(groups: retained);
});

/// 按当前查询条件筛选并排序后的房源。
final listingsProvider = StreamProvider<List<Listing>>(
  (ref) => ref
      .watch(listingRepositoryProvider)
      .watchListings(ref.watch(effectiveListingQueryProvider)),
);

/// 全部房源的封面照片，用于列表卡片。
final coverMediaProvider = StreamProvider<List<MediaItem>>(
  (ref) => ref.watch(listingRepositoryProvider).watchCoverMedia(),
);

/// 全部分组，按名称排序。
final groupsProvider = StreamProvider<List<Group>>(
  (ref) => ref.watch(listingRepositoryProvider).watchGroups(),
);

/// 全部房源与分组的关联，用于按分组筛选房源列表。
final listingGroupLinksProvider = StreamProvider<List<ListingGroup>>(
  (ref) => ref.watch(listingRepositoryProvider).watchListingGroups(),
);

/// 全部房源的 id，不受当前搜索、排序和筛选影响；对比篮用它剔除已删除的房源。
final listingIdsProvider = StreamProvider<Set<int>>(
  (ref) => ref
      .watch(listingRepositoryProvider)
      .watchListings(const ListingQuery())
      .map((listings) => {for (final listing in listings) listing.id}),
);

/// 对比篮（只在内存里，不落库）：按勾选顺序保存要对比的房源 id。
class CompareBasketNotifier extends Notifier<List<int>> {
  @override
  List<int> build() => const [];

  /// 勾选或取消一套房源；对比篮满时返回 false，不加入。
  bool toggle(int listingId) {
    if (state.contains(listingId)) {
      state = [
        for (final id in state)
          if (id != listingId) id,
      ];
      return true;
    }
    if (state.length >= comparisonBasketLimit) {
      return false;
    }
    state = [...state, listingId];
    return true;
  }

  /// 从对比篮里移出一套房源。
  void remove(int listingId) {
    if (!state.contains(listingId)) {
      return;
    }
    state = [
      for (final id in state)
        if (id != listingId) id,
    ];
  }
}

final compareBasketProvider =
    NotifierProvider<CompareBasketNotifier, List<int>>(
      CompareBasketNotifier.new,
    );

/// 当前有效的对比篮：已删除房源的 id 被剔除，不显示幽灵列。
final effectiveCompareBasketProvider = Provider<List<int>>((ref) {
  final basket = ref.watch(compareBasketProvider);
  final existing = ref.watch(listingIdsProvider).value;
  if (existing == null) {
    return basket;
  }
  final retained = [
    for (final id in basket)
      if (existing.contains(id)) id,
  ];
  return retained.length == basket.length ? basket : retained;
});

/// 录入表单的「最近用过的值」：取自最近更新的房源，不另存预设。
final recentFieldValuesProvider = FutureProvider.autoDispose<RecentFieldValues>(
  (ref) => ref.watch(listingRepositoryProvider).getRecentFieldValues(),
);

/// 系统定位；测试里换成假实现。
final locationServiceProvider = Provider<LocationService>(
  (ref) => const GeolocatorLocationService(),
);

/// 天地图 Key，编译时用 `--dart-define=TIANDITU_TK=…` 注入，不进仓库。
///
/// 为空时仍能定位并保存坐标，只是地址回填不可用。
final tiandituKeyProvider = Provider<String>(
  (ref) => const String.fromEnvironment('TIANDITU_TK'),
);

/// 天地图逆地理编码用的 HTTP 客户端；测试里换成假的。
final tiandituHttpClientProvider = Provider<http.Client>((ref) {
  final client = http.Client();
  ref.onDispose(client.close);
  return client;
});

/// 逆地理编码；测试里通过覆盖 Key 与 HTTP 客户端让它返回假响应。
final reverseGeocoderProvider = Provider<ReverseGeocoder>(
  (ref) => TiandituReverseGeocoder(
    ref.watch(tiandituHttpClientProvider),
    key: ref.watch(tiandituKeyProvider),
  ),
);
