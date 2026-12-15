# 01: 工程骨架与数据模型

**What to build:** 应用能启动并显示空的房源列表，底部有「房源」「设置」两个 tab，房源页导航栏下有「房源列表」「分组列表」两个子 tab。数据库一次建好全部表和字段——房源主表、额外固定费用、房源来源、家电、优点、缺点、媒体、分组、房源与分组的关联——之后的票不再改表结构。界面文案交给 slang 管理；需要序列化的模型交给 freezed 与 json_serializable 生成。Android 与 iOS 的网络、定位、相机、相册、麦克风权限声明配好。这张票没有用户可见的业务行为，它的验证依据是数据层测试。

**Blocked by:** None (can start immediately)

**Status:** ready-for-agent

- [ ] 应用能在 Android 和 iOS 启动，底部有「房源」「设置」两个 tab，房源页有「房源列表」「分组列表」两个子 tab。
- [ ] 数据库包含 spec 列出的全部表和字段；数据层缝的测试证明每个字段写入再读出一致。
- [ ] 界面文案经 slang 管理；需要序列化的模型经 freezed 与 json_serializable 生成。
- [ ] Android 主清单声明了网络、精准定位、大致定位权限；iOS 声明了定位（使用期间）、相机、相册、麦克风的用途说明。
- [ ] `flutter analyze` 和全部测试通过。
