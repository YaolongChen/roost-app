import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:roost/data/location/location_service.dart';
import 'package:roost/data/repositories/listing_repository.dart';

import '../support/fake_location_service.dart';
import '../support/form_helpers.dart';
import '../support/roost_app_harness.dart';

http.Response jsonResponse(Map<String, Object?> body) {
  return http.Response.bytes(
    utf8.encode(jsonEncode(body)),
    200,
    headers: {'content-type': 'application/json; charset=utf-8'},
  );
}

Map<String, Object?> tiandituSuccess({
  String formattedAddress = '北京市西城区西什库大街31号院23东方开元信息科技公司',
  String city = '北京市西城区',
  String street = '西什库大街31号院23',
  Object? addressDistance = 38,
}) => {
  'result': {
    'formatted_address': formattedAddress,
    'location': {'lon': 116.37304, 'lat': 39.92594},
    'addressComponent': {
      'address': street,
      'city': city,
      'road': '大红罗厂街',
      'poi_distance': '38',
      'address_distance': addressDistance,
    },
  },
  'msg': 'ok',
  'status': '0',
};

void main() {
  testWidgets('获取位置后回填地址，详情显示坐标、完整地址原文和到最近门址的距离', (tester) async {
    final location = FakeLocationService(
      const LocationFix(latitude: 39.92594, longitude: 116.37304),
    );
    final requests = <http.Request>[];
    final client = MockClient((request) async {
      requests.add(request);
      return jsonResponse(tiandituSuccess());
    });
    await pumpRoostApp(
      tester,
      locationService: location,
      httpClient: client,
      tiandituKey: 'test-tianditu-key',
    );

    await tester.tap(find.text('新建房源'));
    await tester.pumpAndSettle();

    // 名称这类普通字段在语义树里是可编辑的文本框；地址没有这样的输入框。
    expect(
      find.semantics.byPredicate(
        (node) =>
            node.label.contains('名称') &&
            node.getSemanticsData().flagsCollection.isTextField,
      ),
      findsOneWidget,
    );
    expect(
      find.semantics.byPredicate(
        (node) =>
            node.label.contains('地址') &&
            node.getSemanticsData().flagsCollection.isTextField,
      ),
      findsNothing,
    );
    expect(find.text('未定位'), findsOneWidget);

    await tester.tap(find.text('获取位置'));
    await tester.pumpAndSettle();

    expect(location.calls, 1);
    expect(requests, hasLength(1));
    final request = requests.single;
    expect(request.url.scheme, 'https');
    expect(request.url.host, 'api.tianditu.gov.cn');
    expect(request.url.path, '/geocoder');
    expect(request.url.queryParameters['type'], 'geocode');
    expect(request.url.queryParameters['tk'], 'test-tianditu-key');
    final postStr = jsonDecode(
      request.url.queryParameters['postStr']!,
    ) as Map<String, dynamic>;
    expect(postStr['lon'], 116.37304);
    expect(postStr['lat'], 39.92594);
    expect(find.text('北京市西城区西什库大街31号院23'), findsOneWidget);
    expect(find.text('未定位'), findsNothing);

    await enterField(tester, '名称', '西什库两居');
    await tester.tap(find.text('保存'));
    await tester.pumpAndSettle();

    expect(find.text('房源详情'), findsOneWidget);
    expect(find.text('北京市西城区西什库大街31号院23'), findsOneWidget);
    expect(find.text('116.37304'), findsOneWidget);
    expect(find.text('39.92594'), findsOneWidget);
    expect(find.text('38 米'), findsOneWidget);
    // 完整地址原文默认折叠，点开才显示。
    const fullAddress = '北京市西城区西什库大街31号院23东方开元信息科技公司';
    expect(find.text(fullAddress), findsNothing);
    await tester.ensureVisible(find.text('完整地址原文'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('完整地址原文'));
    await tester.pumpAndSettle();
    expect(find.text(fullAddress), findsOneWidget);
    expect(find.text('地址可能不准'), findsNothing);
  });

  testWidgets('权限被拒时显示未定位并提示去系统设置，房源仍能保存', (tester) async {
    final location = FakeLocationService(const LocationPermissionDenied());
    final requests = <http.Request>[];
    final client = MockClient((request) async {
      requests.add(request);
      return jsonResponse(tiandituSuccess());
    });
    await pumpRoostApp(
      tester,
      locationService: location,
      httpClient: client,
      tiandituKey: 'test-tianditu-key',
    );

    await tester.tap(find.text('新建房源'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('获取位置'));
    await tester.pumpAndSettle();

    expect(location.calls, 1);
    expect(requests, isEmpty);
    expect(find.text('未定位'), findsOneWidget);
    expect(find.text('定位权限被拒绝或未开启精准定位，请到系统设置开启'), findsOneWidget);

    await enterField(tester, '名称', '没定位也能存');
    await tester.tap(find.text('保存'));
    await tester.pumpAndSettle();
    expect(find.text('房源详情'), findsOneWidget);
    expect(find.text('没定位也能存'), findsOneWidget);
    expect(find.text('未定位'), findsOneWidget);
  });

  testWidgets('只给大致位置时按未授权处理，显示未定位并提示去系统设置', (tester) async {
    final location = FakeLocationService(const LocationNotPrecise());
    final requests = <http.Request>[];
    final client = MockClient((request) async {
      requests.add(request);
      return jsonResponse(tiandituSuccess());
    });
    await pumpRoostApp(
      tester,
      locationService: location,
      httpClient: client,
      tiandituKey: 'test-tianditu-key',
    );

    await tester.tap(find.text('新建房源'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('获取位置'));
    await tester.pumpAndSettle();

    expect(location.calls, 1);
    expect(requests, isEmpty);
    expect(find.text('未定位'), findsOneWidget);
    expect(find.textContaining('系统设置'), findsOneWidget);
    expect(find.text('未取得地址'), findsNothing);

    await enterField(tester, '名称', '只有大致位置');
    await tester.tap(find.text('保存'));
    await tester.pumpAndSettle();
    expect(find.text('房源详情'), findsOneWidget);
    expect(find.text('未定位'), findsOneWidget);
  });

  testWidgets('定位不可用时显示未定位', (tester) async {
    final location = FakeLocationService(const LocationUnavailable());
    await pumpRoostApp(
      tester,
      locationService: location,
      httpClient: MockClient(
        (request) async => jsonResponse(tiandituSuccess()),
      ),
      tiandituKey: 'test-tianditu-key',
    );

    await tester.tap(find.text('新建房源'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('获取位置'));
    await tester.pumpAndSettle();

    expect(location.calls, 1);
    expect(find.text('未定位'), findsOneWidget);
    expect(find.text('定位不可用或超时，请稍后重试'), findsOneWidget);
  });

  testWidgets('定位超时时显示未定位，房源仍能保存', (tester) async {
    final location = FakeLocationService(const LocationTimedOut());
    await pumpRoostApp(
      tester,
      locationService: location,
      httpClient: MockClient(
        (request) async => jsonResponse(tiandituSuccess()),
      ),
      tiandituKey: 'test-tianditu-key',
    );

    await tester.tap(find.text('新建房源'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('获取位置'));
    await tester.pumpAndSettle();

    expect(location.calls, 1);
    expect(find.text('未定位'), findsOneWidget);
    expect(find.text('定位不可用或超时，请稍后重试'), findsOneWidget);

    await enterField(tester, '名称', '定位超时也存');
    await tester.tap(find.text('保存'));
    await tester.pumpAndSettle();
    expect(find.text('房源详情'), findsOneWidget);
    expect(find.text('未定位'), findsOneWidget);
  });

  testWidgets('定位成功但回填失败时坐标存下、地址为空、显示未取得地址', (tester) async {
    final location = FakeLocationService(
      const LocationFix(latitude: 39.9839, longitude: 116.3168),
    );
    final client = MockClient((request) async {
      return http.Response('server error', 500);
    });
    await pumpRoostApp(
      tester,
      locationService: location,
      httpClient: client,
      tiandituKey: 'test-tianditu-key',
    );

    await tester.tap(find.text('新建房源'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('获取位置'));
    await tester.pumpAndSettle();

    expect(location.calls, 1);
    expect(find.text('未取得地址'), findsOneWidget);
    expect(find.text('重试回填地址'), findsOneWidget);
    expect(find.text('重新定位'), findsOneWidget);
    expect(find.text('地址回填失败，请稍后重试'), findsOneWidget);
    expect(find.text('未定位'), findsNothing);

    await enterField(tester, '名称', '只有坐标');
    await tester.tap(find.text('保存'));
    await tester.pumpAndSettle();

    expect(find.text('房源详情'), findsOneWidget);
    expect(find.text('未取得地址'), findsOneWidget);
    expect(find.text('116.3168'), findsOneWidget);
    expect(find.text('39.9839'), findsOneWidget);
    expect(find.text('完整地址原文'), findsNothing);
  });

  testWidgets('重试回填地址用已存坐标，不重新定位', (tester) async {
    final location = FakeLocationService(
      const LocationFix(latitude: 31.2304, longitude: 121.4737),
    );
    final requests = <http.Request>[];
    final client = MockClient((request) async {
      requests.add(request);
      return jsonResponse(
        tiandituSuccess(
          formattedAddress: '北京市海淀区中关村大街1号',
          city: '北京市海淀区',
          street: '中关村大街1号',
          addressDistance: 23,
        ),
      );
    });
    final app = await pumpRoostApp(
      tester,
      locationService: location,
      httpClient: client,
      tiandituKey: 'test-tianditu-key',
    );
    await saveListingForTest(
      tester,
      ListingRepository(app.database),
      ListingDraft(name: '待回填', longitude: 116.3168, latitude: 39.9839),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('待回填'));
    await tester.pumpAndSettle();
    expect(find.text('房源详情'), findsOneWidget);
    expect(find.text('未取得地址'), findsOneWidget);
    await tester.tap(find.text('编辑'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('重试回填地址'));
    await tester.pumpAndSettle();

    expect(location.calls, 0);
    expect(requests, hasLength(1));
    final postStr = jsonDecode(
      requests.single.url.queryParameters['postStr']!,
    ) as Map<String, dynamic>;
    expect(postStr['lon'], 116.3168);
    expect(postStr['lat'], 39.9839);
    expect(find.text('北京市海淀区中关村大街1号'), findsOneWidget);
    expect(find.text('未取得地址'), findsNothing);

    await tester.tap(find.text('保存'));
    await tester.pumpAndSettle();
    expect(find.text('房源详情'), findsOneWidget);
    expect(find.text('北京市海淀区中关村大街1号'), findsOneWidget);
    expect(find.text('23 米'), findsOneWidget);
  });

  testWidgets('已有坐标时重新定位先确认，取消不覆盖，确认成功后覆盖，失败回到未定位', (tester) async {
    final location = FakeLocationService(
      const LocationFix(latitude: 31.2304, longitude: 121.4737),
    );
    final requests = <http.Request>[];
    final client = MockClient((request) async {
      requests.add(request);
      return jsonResponse(
        tiandituSuccess(
          formattedAddress: '上海市黄浦区人民大道200号',
          city: '上海市黄浦区',
          street: '人民大道200号',
          addressDistance: 20,
        ),
      );
    });
    final app = await pumpRoostApp(
      tester,
      locationService: location,
      httpClient: client,
      tiandituKey: 'test-tianditu-key',
    );
    await saveListingForTest(
      tester,
      ListingRepository(app.database),
      ListingDraft(
        name: '旧位置',
        address: '北京市海淀区旧地址1号',
        fullAddressText: '北京市海淀区旧地址1号',
        longitude: 116.3168,
        latitude: 39.9839,
        nearestDoorDistanceMeters: 10,
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('旧位置'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('编辑'));
    await tester.pumpAndSettle();
    expect(find.text('北京市海淀区旧地址1号'), findsOneWidget);

    await tester.tap(find.text('重新定位'));
    await tester.pumpAndSettle();
    expect(find.text('重新定位会用当前位置覆盖已保存的坐标和地址，确定继续吗？'), findsOneWidget);
    expect(location.calls, 0);
    expect(requests, isEmpty);

    await tester.tap(find.text('取消'));
    await tester.pumpAndSettle();
    expect(find.text('确定'), findsNothing);
    expect(location.calls, 0);
    expect(requests, isEmpty);
    expect(find.text('北京市海淀区旧地址1号'), findsOneWidget);

    // 重新定位失败：按 spec/ADR 经纬度与地址都为空，显示未定位并提示去系统设置。
    location.result = const LocationPermissionDenied();
    await tester.tap(find.text('重新定位'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('确定'));
    await tester.pumpAndSettle();
    expect(location.calls, 1);
    expect(requests, isEmpty);
    expect(find.text('北京市海淀区旧地址1号'), findsNothing);
    expect(find.text('未定位'), findsOneWidget);
    expect(find.text('定位权限被拒绝或未开启精准定位，请到系统设置开启'), findsOneWidget);
    expect(find.text('重试回填地址'), findsNothing);
    expect(find.text('重新定位'), findsNothing);

    location.result = const LocationFix(latitude: 31.2304, longitude: 121.4737);
    await tester.tap(find.text('获取位置'));
    await tester.pumpAndSettle();

    expect(location.calls, 2);
    expect(requests, hasLength(1));
    final postStr = jsonDecode(
      requests.single.url.queryParameters['postStr']!,
    ) as Map<String, dynamic>;
    expect(postStr['lon'], 121.4737);
    expect(postStr['lat'], 31.2304);
    expect(find.text('上海市黄浦区人民大道200号'), findsOneWidget);
    expect(find.text('北京市海淀区旧地址1号'), findsNothing);
    expect(find.text('定位权限被拒绝或未开启精准定位，请到系统设置开启'), findsNothing);

    await tester.tap(find.text('保存'));
    await tester.pumpAndSettle();
    expect(find.text('房源详情'), findsOneWidget);
    expect(find.text('上海市黄浦区人民大道200号'), findsOneWidget);
    expect(find.text('121.4737'), findsOneWidget);
    expect(find.text('31.2304'), findsOneWidget);
    expect(find.text('北京市海淀区旧地址1号'), findsNothing);
  });

  testWidgets('重新定位成功但回填失败时清掉旧地址，只留新坐标', (tester) async {
    final location = FakeLocationService(
      const LocationFix(latitude: 31.2304, longitude: 121.4737),
    );
    final client = MockClient((request) async {
      return http.Response('server error', 500);
    });
    final app = await pumpRoostApp(
      tester,
      locationService: location,
      httpClient: client,
      tiandituKey: 'test-tianditu-key',
    );
    await saveListingForTest(
      tester,
      ListingRepository(app.database),
      ListingDraft(
        name: '换位置失败',
        address: '北京市海淀区旧地址1号',
        fullAddressText: '北京市海淀区旧地址1号',
        longitude: 116.3168,
        latitude: 39.9839,
        nearestDoorDistanceMeters: 10,
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('换位置失败'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('编辑'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('重新定位'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('确定'));
    await tester.pumpAndSettle();

    expect(find.text('未取得地址'), findsOneWidget);
    expect(find.text('北京市海淀区旧地址1号'), findsNothing);
    expect(find.text('地址回填失败，请稍后重试'), findsOneWidget);

    await tester.tap(find.text('保存'));
    await tester.pumpAndSettle();
    expect(find.text('房源详情'), findsOneWidget);
    expect(find.text('未取得地址'), findsOneWidget);
    expect(find.text('121.4737'), findsOneWidget);
    expect(find.text('31.2304'), findsOneWidget);
    expect(find.text('北京市海淀区旧地址1号'), findsNothing);
  });

  testWidgets('未注入天地图 Key 时仍能定位存坐标，地址回填不可用并提示', (tester) async {
    final location = FakeLocationService(
      const LocationFix(latitude: 39.9839, longitude: 116.3168),
    );
    final requests = <http.Request>[];
    final client = MockClient((request) async {
      requests.add(request);
      return jsonResponse(tiandituSuccess());
    });
    await pumpRoostApp(tester, locationService: location, httpClient: client);

    await tester.tap(find.text('新建房源'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('获取位置'));
    await tester.pumpAndSettle();

    expect(location.calls, 1);
    expect(requests, isEmpty);
    expect(find.text('未取得地址'), findsOneWidget);
    expect(find.text('未配置天地图 Key，地址回填不可用'), findsOneWidget);
    expect(find.text('地址回填失败，请稍后重试'), findsNothing);
    expect(find.text('重试回填地址'), findsOneWidget);
    expect(find.text('重新定位'), findsOneWidget);

    await tester.tap(find.text('重试回填地址'));
    await tester.pumpAndSettle();
    expect(requests, isEmpty);
    expect(find.text('未配置天地图 Key，地址回填不可用'), findsOneWidget);

    await enterField(tester, '名称', '没 Key 也要存坐标');
    await tester.tap(find.text('保存'));
    await tester.pumpAndSettle();
    expect(find.text('房源详情'), findsOneWidget);
    expect(find.text('未取得地址'), findsOneWidget);
    expect(find.text('116.3168'), findsOneWidget);
    expect(find.text('39.9839'), findsOneWidget);
  });

  testWidgets('到最近门址超过 100 米时详情提示地址可能不准', (tester) async {
    final app = await pumpRoostApp(tester);
    final repository = ListingRepository(app.database);
    await saveListingForTest(
      tester,
      repository,
      ListingDraft(
        name: '正好一百米',
        address: '北京市海淀区一百米1号',
        fullAddressText: '北京市海淀区一百米1号',
        longitude: 116.3168,
        latitude: 39.9839,
        nearestDoorDistanceMeters: 100,
      ),
    );
    await saveListingForTest(
      tester,
      repository,
      ListingDraft(
        name: '超过一百米',
        address: '北京市海淀区一百零一米1号',
        fullAddressText: '北京市海淀区一百零一米1号',
        longitude: 116.3168,
        latitude: 39.9839,
        nearestDoorDistanceMeters: 101,
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('正好一百米'));
    await tester.pumpAndSettle();
    expect(find.text('100 米'), findsOneWidget);
    expect(find.text('地址可能不准'), findsNothing);

    await tester.tap(find.byTooltip('返回'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('超过一百米'));
    await tester.pumpAndSettle();
    expect(find.text('101 米'), findsOneWidget);
    expect(find.text('地址可能不准'), findsOneWidget);
  });

  testWidgets('街道门牌为空时地址退回完整地址原文，距离支持字符串', (tester) async {
    final location = FakeLocationService(
      const LocationFix(latitude: 39.9, longitude: 116.4),
    );
    final client = MockClient((request) async {
      return jsonResponse(
        tiandituSuccess(
          formattedAddress: '北京市东城区东华门街道7号北京邮政速递局前门东大街',
          city: '北京市东城区',
          street: '',
          addressDistance: '9',
        ),
      );
    });
    await pumpRoostApp(
      tester,
      locationService: location,
      httpClient: client,
      tiandituKey: 'test-tianditu-key',
    );

    await tester.tap(find.text('新建房源'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('获取位置'));
    await tester.pumpAndSettle();

    expect(find.text('北京市东城区东华门街道7号北京邮政速递局前门东大街'), findsOneWidget);
    expect(find.text('未取得地址'), findsNothing);

    await enterField(tester, '名称', '门牌为空');
    await tester.tap(find.text('保存'));
    await tester.pumpAndSettle();
    expect(find.text('北京市东城区东华门街道7号北京邮政速递局前门东大街'), findsOneWidget);
    expect(find.text('9 米'), findsOneWidget);
  });

  final geocodeFailureResponses =
      <String, Future<http.Response> Function(http.Request)>{
        '网络异常': (request) async =>
            throw http.ClientException('network down', request.url),
        'Key 无效（status 非 0）': (request) async =>
            jsonResponse({'msg': '非法Key', 'status': '1'}),
        '响应缺少 status': (request) async =>
            jsonResponse({'result': tiandituSuccess()['result'], 'msg': 'ok'}),
        '响应不是 JSON': (request) async => http.Response('not-json', 200),
        '没有可用地址': (request) async => jsonResponse({
          'result': {
            'formatted_address': '',
            'addressComponent': {'city': '', 'address': ''},
          },
          'msg': 'ok',
          'status': '0',
        }),
      };

  for (final entry in geocodeFailureResponses.entries) {
    testWidgets('回填失败（${entry.key}）时保留坐标、地址为空并显示未取得地址', (tester) async {
      final location = FakeLocationService(
        const LocationFix(latitude: 39.9839, longitude: 116.3168),
      );
      final client = MockClient(entry.value);
      await pumpRoostApp(
        tester,
        locationService: location,
        httpClient: client,
        tiandituKey: 'test-tianditu-key',
      );

      await tester.tap(find.text('新建房源'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('获取位置'));
      await tester.pumpAndSettle();

      expect(location.calls, 1);
      expect(find.text('未取得地址'), findsOneWidget);
      expect(find.textContaining('116.3168'), findsOneWidget);
      expect(find.textContaining('39.9839'), findsOneWidget);
      expect(find.text('地址回填失败，请稍后重试'), findsOneWidget);
    });
  }
}
