# 10: 列表的搜索、排序与筛选

**What to build:** 房源列表可以按名称和地址搜索；默认按最近更新排序，可以换成月租、综合评分、建筑面积、看房日期，空值排在最后；可以按分组（多选）、看房状态和月租区间筛选。列表卡片显示封面、名称、月租、户型与面积、综合评分、看房状态和所属分组；地址为空时显示「未定位」。

**Blocked by:** 04 费用与租约条款与派生指标；05 室内配置与现场验房、主观决策的录入；06 分组；08 照片与视频

**Status:** ready-for-agent

- [x] 搜索按名称和地址匹配。
- [x] 四种排序都能用，默认是最近更新，空值排在最后。
- [x] 分组、看房状态、月租区间三种筛选都能用，分组可多选。
- [x] 卡片显示上面列出的全部信息；地址为空时显示「未定位」。
- [x] 数据层缝的测试覆盖筛选和排序的组合。

## Comments

实现要点：

- 查询条件 `ListingQuery`（`lib/domain/listing_query.dart`）：搜索词、排序字段、排序方向、分组筛选、看房状态集合、月租区间，带 `copyWith` / `toggleViewingStatus` / `withRentRange` / `withoutFilters` 和相等性。`filterCount` 统计生效的筛选条数：每个选中的分组（含「未分组」）和每个选中的看房状态各一条，月租区间算一条。
- 排序方向（产品决定）：月租、综合评分、建筑面积、看房日期默认都从高到低（看房日期从近到远），旁边有方向切换按钮，图标表示当前方向、提示写「切换为…」。换排序字段时方向回到默认降序；空值始终排在最后。
- 看房状态筛选（产品决定）：五个状态各一个可多选标签，与分组一样的并集语义。
- 数据层：仓储 `watchListings(ListingQuery)` 用 SQL 做搜索（名称或地址 `LIKE`，转义 `%`、`_`、`\`，忽略首尾空白）、看房状态（`isInValues`）、月租闭区间（启用区间时没填月租的房源不命中）、分组（`EXISTS` / `NOT EXISTS`，多选并集、「未分组」可与分组一起选）和排序（`NullsOrder.last`，并列时按 `updatedAt desc, id desc` 兜底）。新增 `watchCoverMedia()` 给列表取封面。
- provider：`listingQueryProvider`（Riverpod `Notifier`）、`effectiveListingQueryProvider`（剔除已删除的分组 id，保留票 06 的行为）、`listingsProvider`（依赖生效查询）、`coverMediaProvider`。
- 界面（`lib/ui/listings_page.dart`）：搜索框常驻；排序下拉、方向按钮和「筛选」开关常驻；分组、看房状态、月租区间放进可折叠面板，默认收起，有筛选时按钮显示「筛选（n 项）」，面板末尾是「清空筛选」。卡片（`lib/ui/listing_card.dart`）显示封面或占位图标、名称、地址（空则「未定位」）、月租、户型、建筑面积、综合评分、看房状态和所属分组。
- 文案进 `lib/i18n/zh.i18n.json` 并重新生成 slang 代码。

取舍与说明：

- 票 06 的分组筛选栏从「常驻列表顶部」改成「折叠面板里」。四种筛选常驻时表头太高，默认 800×600 视口下列表只剩两张多卡片，票 08 的 `listing_costs_test` 里第三张卡片会被懒加载卸载。现在搜索和排序常驻、筛选收起，`groups_test` 的四个用例改成先点「筛选」展开。
- `ListingGroupFilter.matches` 随分组筛选迁入 SQL 而删除，并集与「未分组」语义改由数据层用例覆盖；`listing_group_filter_test.dart` 只留状态切换、`retainingGroups` 和相等性。
- `listing_costs_test.dart` 的 `openListing` 加了「先把列表滚回顶部」：表头占高后列表可滚动，滚到底时第一张卡片已被卸载。
- 方向按钮对「最近更新」也生效（换成从旧到新）：把「每个排序项都有一个方向按钮」理解为对当前选中的排序生效。
- 地址为空时显示「未定位」，按票据字面，不区分「未取得地址」。
- 规模假设 10–50 套房源，不做分页；搜索每次按键查一次库。

验证：`dart run slang` 后生成物与提交一致；`dart format --output=none --set-exit-if-changed lib test` 通过；`flutter analyze --no-pub` 无问题；`flutter test --no-pub` 131 个用例全部通过。新增测试：

- `test/data/listing_query_test.dart`（10 个，数据层缝，内存 drift 库加真实仓储）：搜索按名称和地址匹配、忽略首尾空白、`%` 与 `_` 按字面匹配；默认按最近更新；四种排序默认降序与切换升序、空值最后、并列按最近更新；搜索、分组、看房状态、月租区间和排序同时生效。
- `test/ui/list_search_sort_filter_test.dart`（4 个，界面缝）：按名称和地址搜索；切换排序与方向且空值最后；三种筛选与清空筛选；卡片显示封面、地址和各项摘要，地址为空显示「未定位」。
- 调整过的测试：`test/ui/groups_test.dart`（四个用例先展开筛选面板）、`test/ui/listing_costs_test.dart`（`openListing` 先滚回顶部）、`test/domain/listing_group_filter_test.dart`（去掉 `matches` 用例）、`test/support/form_helpers.dart`（`ensureVisibleIfNeeded`）、`test/support/roost_app_harness.dart`（`useTallView` 从 `groups_test` 移过来）。

未验证：

- 没有在真机或模拟器上运行，也没有跑 Android/iOS 构建；widget 测试不证明能构建。
- 卡片封面的真实像素渲染没有验证：界面缝用例把封面 PNG 真实写进沙盒，验证到读得到字节、交给图片控件、不再显示占位图标和语义标签；图片解码在 widget 测试里不保证完成。
- 筛选面板展开后的实际高度、10–50 套房源下的滚动手感没有测。
- 本机 `git fetch origin` 因 TLS 握手失败连不上远端，分支基于本地 `origin/master`（b685c03），没有推送，也没有建 PR。

代码审查后的补充：

- 两轴审查都给出 PASS：规范轴没有文档硬性违规，需求轴确认验收项全部达成。需求轴子代理自己实跑了新增的 10 个数据层用例和 4 个界面用例，全部通过。
- 已按审查调整：
  - 卡片地址改成「没填或只有空白都显示『未定位』」。`_checkLocation` 允许带坐标时存下纯空白地址，原来卡片会显示空白，不符合「地址为空时显示『未定位』」；界面缝用例补了一条地址只有空白的房源。
  - 月租区间的两个输入框抽成 `_RentField`，不再各写一遍。
  - 「哪些排序按时间」收进 `ListingSort.sortsByTime`，方向提示不再自己判断。
- 审查提出、这次没有改的地方和理由：
  - spec 界面一节写「不做分页和懒加载」，列表控件仍用 `ListView.builder` 按需构建卡片。数据层不做分页，`watchListings` 一次给出全部行；一次性构建全部卡片会把 10–50 张封面同时解码进内存（`MediaThumbnail` 用 `Image.memory` 按原图解码），所以保留按需构建，`listing_costs_test` 的 `openListing` 仍然先滚回顶部。
  - 月租区间不校验下限是否大于上限：下限大于上限时结果是空列表并显示「没有符合条件的房源」。要不要给出提示属于产品决定，票据没有要求，这次不加。
  - `ListingQuery.copyWith` 与 `withRentRange` 各自手抄字段：月租的 null 要能表达「这一侧不限」，用哨兵值统一会牺牲类型安全，保持现状。
  - `_updateQuery` 只是转发给 notifier：它在界面里有 8 处调用，去掉只会让每个调用处更啰嗦。
  - 界面缝用例用 `find.byIcon(Icons.image_outlined)` 区分「封面照片」和「占位图」：图标是用户可见元素，区分这两者只能靠它，用例没有按项目内部组件类型定位。
- 审查后重新跑 `dart format lib test`（无改动）、`flutter analyze --no-pub`（无问题）和 `flutter test --no-pub`（131 个用例）通过。


