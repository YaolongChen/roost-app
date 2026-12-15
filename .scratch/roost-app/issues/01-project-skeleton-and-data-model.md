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
- 枚举以中文标签文本存进 TEXT 列，标签取自 slang 的中文文案，界面与存储共用一份。
- 照片的空间标签存成一个 JSON 数组文本列。
- 仓储 `ListingRepository` 在一个事务里整条保存草稿（先清子清单再按草稿重写，媒体带 id 的保留原 id），`deleteListing` 连子记录和分组关联一起删，并返回被删媒体文件的相对路径。
- 数据层另外守三条规则：名称不能为空；只有照片能当封面；一条房源最多一张封面。
- 分组只做了最小读写（新建、列表、按名称唯一），重命名和删除留给票 06。

取舍与说明：

- 户型里的「卫」和「卫生间数量」按 spec 的两处描述分成两列保存，没有合并。
- 优点、缺点表的文本列叫 `content`，因为叫 `text` 会和 drift 的 `text()` 冲突。
- slang 的 build_runner 插件与本工程的 build_runner 2.17 依赖的 build 版本不兼容，文案改用 `dart run slang` 生成（配置在 `slang.yaml`），drift、freezed、json_serializable 仍走 build_runner。
- 这张票里没有需要序列化的模型；freezed 与 json_serializable 的工具链已装好，并用临时模型验证过能生成，验证后已删除。

未验证：

- 没有在真机或模拟器上启动过应用，导航结构只由界面缝的 widget 测试覆盖。
- 平台权限声明只改了清单文件，没有跑过 Android 与 iOS 的构建。
