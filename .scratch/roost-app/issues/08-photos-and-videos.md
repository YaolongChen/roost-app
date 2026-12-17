# 08: 照片与视频

**What to build:** 房源可以拍摄或从相册导入照片和视频，文件复制进应用沙盒，数据库只存相对路径，视频原样复制不压缩、缩略图取首帧。照片可以打空间标签（客厅、卧室、厨房、卫生间、阳台、外观），可多选也可以不打；可以指定一张照片作为列表封面。详情页可以浏览和删除媒体，删除时文件一并清掉。

**Blocked by:** 05 室内配置与现场验房、主观决策的录入

**Status:** wontfix

- [ ] 能拍摄或导入照片和视频，保存后详情页能看到。
- [x] 照片能打空间标签，详情页按标签分组浏览。
- [x] 能指定一张照片作为封面；视频不能当封面。
- [x] 删除媒体后数据库记录和沙盒里的文件都被清掉。
- [x] 界面缝的测试用假的媒体来源覆盖"导入照片后出现在详情页"。

## Comments

- 视频缩略图的依赖换成了 `fc_native_video_thumbnail` 3.x。原定的 `video_thumbnail` 0.5.6 已经停更，它的 Android Gradle 脚本用了 `jcenter()`，在工程当前的 Gradle 9.5 上构建不过。
- 用法：`FcNativeVideoThumbnail().saveThumbnailToFile(srcFile:, destFile:, width:, height:)`，宽高都要大于 0，格式只支持 jpeg。取首帧不用传 `at`；3.x 在 Android 上对文件路径不支持按时间取帧。
- 4.0.0 要求 iOS 16，工程目前是 iOS 15，所以停在 3.x；以后要升 4.x 得先决定是否抬高 iOS 最低版本。

实现要点：

- 平台边缘分在 `lib/data/media/` 的接口后面，测试里用假实现替换：
  - `MediaSource`（`ImagePickerMediaSource`）：`pickPhotos` / `pickVideos` 带 `MediaOrigin.camera|gallery`；相机用 `pickImage` / `pickVideo`，相册用 `pickMultiImage` / `pickMultiVideo` 可多选。`mediaSourceProvider` 在界面缝测试里换成 `FakeMediaSource`。
  - `VideoThumbnailer`（`FcVideoThumbnailer`）：用 `fc_native_video_thumbnail` 3.0.1 的 `saveThumbnailToFile`，宽高 320、JPEG、显式传 `at = 0` 微秒取首帧（见下方代码审查补充）；`videoThumbnailerProvider` 测试里换成 `FakeVideoThumbnailer`。
  - `MediaFileStore` 增加 `copyInto`（原样 `File.copy` 进 `<应用文档目录>/media/<微秒>_<序号>.<原扩展名>`，返回 `/` 分隔的相对路径，不覆盖已有文件）和 `resolveFile`（把相对路径解析到基准目录内，逃出基准目录抛 `ArgumentError`）；`MediaImporter` 负责「复制 + 视频取缩略图」并返回 `ImportedMedia`，缩略图路径同目录 `<stem>_thumb.jpg`；缩略图生成失败只丢缩略图，视频仍导入。视频不压缩、不转码，字节原样复制。`mediaImporterProvider` 组合 store 与 thumbnailer。
- 仓储新增 `deleteMediaItem(listingId, mediaId)`：只删属于该房源的一条媒体记录并更新房源 `updatedAt`，返回它的原文件相对路径和缩略图相对路径；找不到或不属于该房源时什么都不做。原有 `saveListing` 的封面校验（只有照片能当封面、最多一张）和 `deleteListing` 清理全部媒体路径保持不变，补了视频当封面的数据层用例。
- 表单「多媒体与主观决策」里新增「照片与视频」区块（`ListingMediaEntry`，放在该分区最前）：拍照、从相册导入照片、拍摄视频、从相册导入视频四个按钮；导入过程中禁用按钮与保存并显示「正在导入…」；失败提示「导入失败，请重试」；导入的媒体计入该分区「已填 n/5」。
  - 每个照片卡片有六个空间标签 `FilterChip`（可多选、可都不选、再点取消）；照片有「设为封面 / 取消封面」，一条房源最多一张封面，点另一张照片会把封面转过去；视频卡片不提供封面操作。标签保存时按枚举顺序写回，未选时存 `null`。
  - 媒体在导入时就复制进沙盒并加进内存草稿；新导入的媒体在表单里移除或放弃表单时立刻删文件；编辑已有房源时移除的既有媒体要等保存成功后才删文件（放弃编辑不动文件）。保存流程会等「已移除媒体的文件清理」完成再返回详情。
- 详情页的「多媒体与主观决策」里新增媒体浏览区：按 `groupMediaForBrowser` 分组，顺序为六个空间标签、未打标签照片、视频、户型草图，空组不显示；分组标题带张数（如「客厅（2）」「阳台（1）」「未打标签（1）」「视频（1）」）。一张照片可同时出现在多个标签组里。每张卡片显示缩略图/占位图标、类型、封面角标和删除按钮；点开进入查看页，照片可缩放，视频用 `video_player` 播放。
  - 删除媒体先确认；确认后删数据库记录，再用 `MediaFileStore.deleteFiles` 删原文件和缩略图，然后重新加载详情；文件清理失败时记录照删并提示「媒体已删除，但它的文件没有清理干净」。
- 新增 `lib/ui/media_thumbnail.dart`（预览：先读取文件字节再 `Image.memory`，视频用缩略图；没有缩略图/读不出来用占位图标；封面角标）与 `lib/ui/media_viewer_page.dart`（照片查看和视频播放）。预览改为读字节而不是 `Image.file`，因为 Windows 上内存映射的预览会锁住文件，导致删除测试删不掉；读字节时同步读完立刻释放句柄。
- 新文案进 `lib/i18n/zh.i18n.json`（`fields.media` 与 `media.*`），重新生成了 slang 代码；新增 `lib/domain/media_gallery.dart`（分组纯函数）。

取舍与说明：

- 媒体在「导入」时就复制进沙盒（还没保存房源），所以放弃表单/移除新导入媒体时要主动清理这些文件；编辑时移除既有媒体则等保存成功后才删文件，避免放弃编辑后数据库还指向已删文件。
- 详情页多标签照片在每个命中的标签组里各出现一次（标签浏览语义）；分组标题的张数是该组包含的照片/视频张数。
- 列表卡片显示封面留给票 10；本票只把 `isCover` 存进库、在表单/详情显示「封面」角标。
- Android 上 `image_picker` 的 lost data（Activity 被系统回收后取回结果）没有接入；真机权限流程未验证。
- 视频播放用 `video_player`，缩略图真机生成用 `fc_native_video_thumbnail`：视频播放没有任何测试覆盖，缩略图只有假实现覆盖了「被调用、目标路径、落盘字节」，真机都没验证。照片查看页只测了能打开、显示「照片」标题且没有错误提示，缩放手感没有测。

验证：`dart run slang`、`dart run build_runner build` 后生成物与提交一致；`dart format --output=none --set-exit-if-changed lib test` 通过；`flutter analyze --no-pub` 无问题；`flutter test --no-pub` 103 个用例全部通过。新增测试：
- `test/data/media_import_test.dart`（5 个）：照片原样复制并保留扩展名；视频逐字节原样复制并生成首帧缩略图；每次导入路径不同；缩略图取不到/抛异常时视频仍导入。
- `test/data/listing_repository_test.dart` 新增 3 个：视频不能当封面；删除一条媒体只删它的记录并返回原文件+缩略图路径，别的媒体和房源不受影响；删不属于该房源/不存在的媒体什么都不做。
- `test/domain/media_gallery_test.dart`（2 个）：多标签照片出现在各标签组、未打标签/空标签归组、视频与草图分组及顺序、空媒体没有分组。
- `test/ui/listing_media_test.dart`（8 个，界面缝，假的 `MediaSource` 与假的 `VideoThumbnailer`）：从相册导入照片保存后详情页出现且文件复制进沙盒；拍照、录像、相册照片、相册视频四种来源都能导入并在详情页看到、两个视频字节不变且缩略图落盘；多选空间标签并按标签分组浏览、编辑时回填；指定/改选/取消封面且视频没有封面操作；详情页删除照片与视频后记录和文件（含缩略图）都被清掉、不影响别的房源；点开照片查看大图；编辑表单删除已有媒体并保存后文件被清掉；表单移除新导入媒体或放弃新建表单时文件被清理。

未验证：

- 没有在真机或模拟器上运行：真实相机拍摄、相册多选授权、`image_picker` 的返回与临时文件行为未验证。
- 没有在真机上验证 `fc_native_video_thumbnail` 3.0.1 的首帧生成和 `video_player` 的视频播放；widget 测试只覆盖到缩略图生成器被调用、目标路径与落盘字节（假实现）。
- 没有跑 Android/iOS 构建。

代码审查后的补充：

- 规范轴/需求轴共同指出：验收第 1 条「能拍摄或导入照片和视频，保存后详情页能看到」只由界面缝的假媒体来源验证了流程与落盘，真实相机拍摄、相册多选授权没有验证；Android 的 `image_picker` lost data 恢复也没接入。按 `CODING_STANDARDS.md`「没有验证的验收项不勾」，这一项改回未勾选；其余四项有测试覆盖，保持勾选。
- 首帧修正：`fc_native_video_thumbnail` 3.0.1 的 Android 实现在不传 `at` 时调用 `getScaledFrameAtTime(-1, OPTION_CLOSEST_SYNC)`（API < 27 是 `getFrameAtTime(-1, …)`），`-1` 表示任意代表帧而不是首帧；iOS 实现则把 null 当 0。现在 `FcVideoThumbnailer` 显式传 `at: FcVideoThumbnailTime(0, FcVideoThumbnailTimeUnit.microseconds)`（Android 代码里 `atUs` 不看 `srcFileUri`，对文件路径也会用），更正上面「取首帧不用传 `at`」的说法。这个真实插件调用仍没有真机验证。
- 更正值票里的验证描述：视频播放没有被任何测试覆盖（没有打开过视频查看页，也没有假 `video_player`）；照片查看页只覆盖到打开查看页且没有错误提示，不覆盖缩放。
- 按代码审查顺带清理：`MediaFileStore.readBytes` 收拢两处「解析相对路径 + 同步读字节并立刻关句柄」；`MediaDraft.fileRelativePaths` 收拢「原文件 + 缩略图」路径拼接；`MediaThumbnail` 去掉没人用的 `fit` 参数；视频查看页初始化失败时释放已经创建的 `VideoPlayerController`。删除媒体的确认/删库/删文件流程与删除房源流程仍有相似形状，但提示文案、错误处理和调用的仓储方法不同，没有抽象成同一个 helper。审查后重新跑 `dart format`、`flutter analyze --no-pub` 与 `flutter test --no-pub`（103 个用例）通过。
## Triage

> *This was generated by AI during triage.*

**Category:** enhancement
**State:** wontfix（已实现）

代理核对：这张票的实现已经合并进 master（`b5ef6db`，PR #31），`Status` 却一直停在 `ready-for-agent`。按「媒体导入」的领域概念查重：拍照、录像与相册选择的平台边缘在 `lib/data/media/`，复制进沙盒与视频首帧缩略图在 `lib/data/media/media_importer.dart`、`media_file_store.dart`、`video_thumbnailer.dart`，表单的照片与视频区块和详情页分组浏览都在，界面缝与数据层用例在 `test/ui/listing_media_test.dart`、`test/data/media_import_test.dart`、`test/data/media_file_store_test.dart`。合并后 master 的 CI `check` 通过（运行 50042353171）。`.out-of-scope/` 里没有文件，没有需要对照的先前拒绝记录。验收 5 条里勾了 4 条，实现与验收一致；剩下的一条要真机上的真实相机和相册，代理做不了。这张票按已实现关闭，不写进 `.out-of-scope/`（那里只记被拒绝的请求）。

实现位置：

- 拍照、录像与相册选择的平台边缘：`lib/data/media/media_source.dart`、`lib/data/media/image_picker_media_source.dart`
- 复制进沙盒与视频首帧缩略图：`lib/data/media/media_importer.dart`、`lib/data/media/media_file_store.dart`、`lib/data/media/video_thumbnailer.dart`
- 表单的照片与视频区块、详情页分组浏览与删除：`lib/ui/listing_form_page.dart`、`lib/ui/listing_detail_page.dart`、`lib/domain/media_gallery.dart`
- 预览与查看页：`lib/ui/media_thumbnail.dart`、`lib/ui/media_viewer_page.dart`
- 文案：`lib/i18n/zh.i18n.json` 及 slang 生成文件
- 测试：`test/ui/listing_media_test.dart`、`test/data/media_import_test.dart`、`test/data/media_file_store_test.dart`

**为什么剩下的验证不能交给代理：** 需要真机或模拟器上的真实相机与相册授权，代理没有。

**待人工验证：**

- [ ] 在真机上拍照、录像、从相册多选导入照片和视频，保存后详情页能看到。
- [ ] 确认相册与相机授权流程；Android 上 `image_picker` 的 lost data（Activity 被系统回收后取回结果）目前没有接入。
- [ ] 结果写回这张票的评论里。
