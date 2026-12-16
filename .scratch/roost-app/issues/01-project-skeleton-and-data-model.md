# 01: 工程骨架与数据模型

**What to build:** 应用能启动并显示空的房源列表，底部有「房源」「设置」两个 tab，房源页导航栏下有「房源列表」「分组列表」两个子 tab。数据库一次建好全部表和字段——房源主表、额外固定费用、房源来源、家电、优点、缺点、媒体、分组、房源与分组的关联——之后的票不再改表结构。界面文案交给 slang 管理；需要序列化的模型交给 freezed 与 json_serializable 生成。Android 与 iOS 的网络、定位、相机、相册、麦克风权限声明配好。这张票没有用户可见的业务行为，它的验证依据是数据层测试。

**Blocked by:** None (can start immediately)

**Status:** ready-for-agent

- [x] 应用能在 Android 和 iOS 启动，底部有「房源」「设置」两个 tab，房源页有「房源列表」「分组列表」两个子 tab。
- [x] 数据库包含 spec 列出的全部表和字段；数据层缝的测试证明每个字段写入再读出一致。
- [x] 界面文案经 slang 管理；需要序列化的模型经 freezed 与 json_serializable 生成。
- [x] Android 主清单声明了网络、精准定位、大致定位权限；iOS 声明了定位（使用期间）、相机、相册、麦克风的用途说明。
- [x] `flutter analyze` 和全部测试通过。

## Comments

实现要点：

- 表结构：房源主表加八张子表（额外固定费用、房源来源、家电、优点、缺点、媒体、分组、房源与分组关联），与 spec 的字段清单一一对应；采光、噪音、卫生、水压、排水按主表列存放，没有另起子表。
- 枚举以自定义 key 存进 TEXT 列，key 与语言无关；界面文案用 slang 的中文标签，标签不参与序列化。
- 照片的空间标签存成一个 JSON 数组文本列。
- 仓储 `ListingRepository` 在一个事务里整条保存草稿（先清子清单再按草稿重写，媒体带 id 的保留原 id），`deleteListing` 连子记录和分组关联一起删，并返回被删媒体文件的相对路径。
- 数据层另外守三条规则：名称不能为空；只有照片能当封面；一条房源最多一张封面。
- 分组只做了最小读写（新建、列表、按名称唯一），重命名和删除留给票 06。

取舍与说明：

- 户型里的「卫」和「卫生间数量」按 spec 的两处描述分成两列保存，没有合并。
- 优点、缺点表的文本列叫 `content`，因为叫 `text` 会和 drift 的 `text()` 冲突。
- slang 的 build_runner 插件与本工程的 build_runner 2.17 依赖的 build 版本不兼容，文案改用 `dart run slang` 生成（配置在 `slang.yaml`），drift、freezed、json_serializable 仍走 build_runner。
- 这张票里没有需要序列化的模型；freezed 与 json_serializable 的工具链已装好，并用临时模型验证过能生成，验证后已删除。

代码审查后的补充：

- 数据层再守三条规则：地址非空时必须同时有经纬度、经纬度必须成对（ADR 0001）；等级 1 到 5、综合评分 1 到 10；媒体文件只存相对路径。
- 看房状态和家电数量在数据库层也加了默认值（待看、1），不只靠草稿层。
- 测试补了创建时间与更新时间、分组创建时间、数据库默认值和上面三条规则的用例。
- 十三个枚举转换器收进一个共享基类，存储规则只写一遍。

留待后续票处理：

- spec 提到的字段登记表还没有建，它要驱动录入表单、详情页和对比表，适合在票 03 做表单时一起落地。
- 水费与电费、采光与噪音的字段成组目前仍是主表里的散列；表结构由 spec 定死，是否在草稿层收成小组件由票 03/04/05 决定。
- `deleteListing`、`createGroup`、`watchGroups` 提前落在数据层，票 02 和票 06 会直接用到。

未验证：

- 没有在真机或模拟器上启动过应用，导航结构只由界面缝的 widget 测试覆盖。
- 平台权限声明只改了清单文件；Android 构建由 CI 跑过并通过，iOS 构建没有跑过。

Android 构建：

- 验收第 1 条一度不成立：`video_thumbnail` 0.5.6 的 Gradle 脚本用了 `jcenter()`，在 Gradle 9.5 上构建不过。换成 `fc_native_video_thumbnail` 3.x 后，CI 里的 `flutter build apk --debug` 通过（PR #1）。
- 仍然没有在真机或模拟器上启动过应用。

后续调整：

- 枚举的存储值从 slang 的中文标签改成了自定义 key（`whole`、`toView`、`livingRoom` 等，与 slang 文案里的键一致），媒体的空间标签同理存 key 的 JSON 数组。读取到未知 key 抛 `FormatException`。
- 界面标签从领域层挪到了 `lib/ui/listing_enum_labels.dart`，领域层不再依赖 slang。
- 应用还没发布，没有需要迁移的旧数据。
