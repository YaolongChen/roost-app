import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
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
