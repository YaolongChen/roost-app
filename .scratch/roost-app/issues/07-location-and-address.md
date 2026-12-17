# 07: 定位与地址

**What to build:** 基础概况与区位里的地址不可手填。点「获取位置」后由系统定位 API 取经纬度，只接受精准定位；拿到坐标后调天地图逆地理编码回填地址（行政区加街道门牌），完整地址原文另存，详情页可展开查看，并显示到最近门址的距离，超过 100 米时提示地址可能不准。失败分三种：权限被拒或不是精准定位，显示「未定位」并提示去系统设置开启；定位不可用或超时，显示「未定位」；定位成功但回填失败，存下坐标、地址为空并显示「未取得地址」，提供「重试回填地址」（用已存坐标）和「重新定位」（用当前位置覆盖坐标，先弹确认）。未定位的房源照样能保存。天地图 Key 通过编译参数注入，不进仓库；未注入时仍可定位存坐标，地址回填不可用并提示。

**Blocked by:** 03 基础概况与区位、房屋物理参数的录入与详情

**Status:** ready-for-agent

- [x] 地址不能手工填写；点「获取位置」后地址由逆地理编码回填，详情页能看到坐标、完整地址原文和到最近门址的距离。
- [x] 权限被拒、只给大致位置、定位超时三种情况都显示「未定位」，房源仍能保存。
- [x] 定位成功但回填失败时坐标存下、地址为空、显示「未取得地址」；「重试回填地址」用已存坐标，不再定位。
- [x] 已有坐标时点「重新定位」先弹确认，确认后才覆盖。
- [x] 未注入天地图 Key 时仍能定位并保存坐标，地址回填不可用并有提示。
- [x] 界面缝的测试用假的定位和假的 HTTP 覆盖回填成功和三种失败。
- [ ] 用真实天地图 Key 在真机上验证回填地址与实际位置一致（需要用户提供 Key；拿不到 Key 时这一项不勾选，并在票据里说明）。

## Comments

实现要点：

- 两个平台边缘各自藏在接口后面（`lib/data/location/`）：
  - `LocationService.locate()` 返回密封结果：精准坐标 `LocationFix`、权限被拒 `LocationPermissionDenied`、只给大致位置 `LocationNotPrecise`、定位服务不可用 `LocationUnavailable`、超时 `LocationTimedOut`。`GeolocatorLocationService` 在点击时先检查系统定位开关，再按需申请权限，再检查 `getLocationAccuracy()` 必须为 `precise`，最后以 15 秒限时取当前位置；异常按上面几类收口。
  - `ReverseGeocoder.reverseGeocode(longitude, latitude)` 返回 `GeocodedAddress`、`ReverseGeocoderNotConfigured` 或 `ReverseGeocodeFailed`。`TiandituReverseGeocoder` 用 HTTPS 调 `https://api.tianditu.gov.cn/geocoder`（`postStr={"lon":…,"lat":…,"ver":1}&type=geocode&tk=…`），坐标原样发送，不做偏移转换。响应模型 `tianditu_models.dart` 用 freezed + json_serializable 生成；地址取 `addressComponent.city` + `addressComponent.address`，街道门牌为空时退回 `formatted_address`，`nearestDoorDistanceMeters` 取 `address_distance`（兼容数字或数字字符串）。HTTP 非 200、`status` 非 `0`、无效 JSON、没有可用地址都算回填失败。
- `lib/providers.dart` 新增 `locationServiceProvider`、`tiandituKeyProvider`（`const String.fromEnvironment('TIANDITU_TK')`，编译参数注入，不进仓库，无设置页入口）、`tiandituHttpClientProvider`、`reverseGeocoderProvider`。README 记了注入方式；未注入时仍能定位并保存坐标，不发 HTTP 请求，显示「未配置天地图 Key，地址回填不可用」。界面缝测试覆盖假的 `LocationService` 和 `http.Client`（`MockClient`）。
- 字段登记表补上 `address`、`longitude`、`latitude`、`nearestDoorDistanceMeters`、`fullAddressText`（属于基础概况与区位），标为 `formEditable: false`，由新的 `ListingLocationEntry` 在表单和详情里整体展示；录入表单没有地址输入框，仓储原有「没有经纬度不能有地址、经纬度必须成对」校验继续兜底。距离阈值 100 米是 `lib/domain/listing_location.dart` 里的纯函数 `addressMayBeInaccurate`。
- 表单的定位区块：未定位时显示「未定位」和「获取位置」；取得坐标后先清掉旧地址、旧完整原文和旧距离，再用坐标调逆地理编码。回填成功显示地址和坐标；回填失败保留坐标、地址为空，显示「未取得地址」「重试回填地址」「重新定位」和失败提示。`重试回填地址` 只拿已存坐标重试，不再调用定位。已有坐标时「重新定位」先弹确认，取消不动任何东西；确认后取新位置，失败则按 spec/ADR 清空经纬度与全部地址信息、显示「未定位」和失败提示，成功才写入新坐标并重新回填。定位过程中「保存」不可点，避免存下半截状态。
- 详情页在基础概况与区位里只读显示「未定位」或「未取得地址」/地址、经度、纬度、到最近门址的距离（米）；完整地址原文用可展开的 `ExpansionTile` 收起，点开才显示；距离超过 100 米时显示「地址可能不准」。
- 新增界面文案都进了 `lib/i18n/zh.i18n.json`，`dart run slang` 重新生成；`listing_field_labels.dart` 补了字段名和「米」。

取舍与说明：

- 任何一次定位失败（权限/大致位置/不可用/超时，包括确认过的重新定位）都按 spec 与 ADR 清空经纬度、地址、完整地址原文和距离，回到「未定位」并给出对应提示。重新定位成功但回填失败时，旧地址同样立刻作废，只留新坐标，显示「未取得地址」。
- 权限类失败只给「请到系统设置开启」的文字提示，没有做跳转系统设置页的按钮；系统定位与天地图的重试都通过再次点表单按钮完成。
- 列表卡片上的地址/搜索、对比表里的地址行仍由后续票（10、11）落地；本票把地址相关字段登记进了字段登记表，供它们在登记表上补齐。
- 定位与逆地理编码的结果先改内存草稿，点「保存」才和整条房源一起落库（与既有表单草稿语义一致）。

验证：`dart run slang` 与 `dart run build_runner build` 后生成物与提交一致；`dart format --output=none --set-exit-if-changed lib test` 通过；`flutter analyze --no-pub` 无问题；`flutter test --no-pub` 85 个用例全部通过。新增 `test/ui/listing_location_test.dart` 的 17 个界面缝用例：回填成功并查看详情坐标/完整原文/距离；街道门牌为空退回完整原文；权限被拒、只给大致位置、定位不可用、定位超时都显示「未定位」且能保存；定位成功但回填失败（HTTP 500、网络异常、status 非 0、缺 status、非 JSON、无可用地址）存坐标、地址为空并显示「未取得地址」；「重试回填地址」用已存坐标且不重新定位；已有坐标时「重新定位」先确认，取消不覆盖，确认后失败回到未定位，确认成功才覆盖；重新定位成功但回填失败清掉旧地址；未注入 Key 仍定位存坐标、不发 HTTP 并提示回填不可用；距离刚好 100 米不提示、101 米提示「地址可能不准」；地址在语义树里没有可编辑文本框。

代码审查后的补充：

- 规范轴：测试里不再用 `TextFormField` 组件类型断言「地址不能手填」，改为用语义树确认带「地址」的节点不是文本输入框；新增 `LocationFailureKind`（失败提示分类）、`ListingLocationStatus`（未定位/未取得地址/已定位）与 `_LocationActivity`（空闲/定位中/回填中）统一状态判断，去掉表单与详情之间重复的状态派生和失败类型 switch。
- 需求轴：定位失败（包括确认后的重新定位）改为按 spec/ADR 清空经纬度与全部地址信息并显示「未定位」，不再保留旧位置；`status` 缺失不再被当成成功，天地图响应必须 `status == '0'`；重试回填开始时清掉上一次定位失败提示；补充断网、Key 无效（status 非 0）、缺 status、非 JSON、无可用地址的界面缝用例。需求轴提到的 `GeolocatorLocationService` 精准定位门槛与异常映射没有单独成缝（spec 规定平台边缘不单独成缝），留给真机验证。

未验证：

- 没有用真实天地图 Key 在真机上验证：没有可用的 Key，也没有真机或模拟器环境，无法确认 Key 类型/白名单、平台坐标直接送天地图后的地址一致性、HTTPS 实际响应格式。最后一条验收项未勾选。需要用户提供可用的天地图 Key（`--dart-define=TIANDITU_TK=…`）并在真机上看一次回填地址是否与现场一致。
- 没有在真机或模拟器上启动过应用，也没有跑 Android/iOS 构建；`GeolocatorLocationService` 的真实平台调用只按 geolocator 的 API 文档实现，没有经过真实设备验证。
