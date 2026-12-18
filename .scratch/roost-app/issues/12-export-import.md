# 12: 导出与导入

**What to build:** 设置页里可以导出和导入。导出生成一个 ZIP，内含带版本号的 JSON 和全部媒体文件，通过系统分享面板发出。导入从文件选择器取 ZIP；JSON 版本不兼容时拒绝并说明原因。导入有两种模式：整体覆盖，清空现有数据后写入导入包的全部内容；合并，房源和媒体按 ID 识别，冲突时以导入包为准覆盖，导入前提示将覆盖多少条，分组按名称识别，重名合并为同一个分组并把关联关系改指过去，媒体文件同名覆盖。

**Blocked by:** 08 照片与视频；09 户型草图

**Status:** ready-for-agent

- [ ] 导出的 ZIP 包含全部数据和媒体文件，能通过系统分享面板发出。
- [x] 整体覆盖导入后，房源、分组、关联关系和媒体文件都与导出时一致。
- [x] 合并导入时按 ID 覆盖，导入前提示将覆盖多少条；分组重名合并为同一个分组。
- [x] 版本不兼容的导入包被拒绝，并有说明。
- [x] 数据层缝的测试覆盖导出再导入的往返，以及合并的冲突规则。

## Comments

### 实现要点
- 备份格式（`lib/data/backup/backup_models.dart`，freezed + json_serializable）：ZIP 固定含 `backup.json` 和按数据库相对路径命名的媒体条目（原文件与缩略图）。清单 `formatVersion = 1`，含 `exportedAt` 与 9 张表的全部行；字段名与列一致，保留 id、createdAt/updatedAt、position、枚举自定义 key（`@JsonKey` 的 fromJson/toJson 调各枚举 `fromKey` / `.key`，不依赖 slang）、`spaceTags` JSON 数组（区分 null 与 `[]`），DateTime 用 ISO8601。没有使用 drift 行类自带的 toJson。
- `BackupService`（`lib/data/backup/backup_service.dart`）：`exportZip` 读 9 张表并通过 `MediaFileStore.readBytes` 读全部引用媒体后打 ZIP；`decodeZip` 用 `ZipDecoder(verify: true)` 解包并完整校验（ZIP 完整、条目名安全、清单存在且可解析、`formatVersion == 1`、枚举/JSON 结构、各表 id 唯一、引用完整、分组名唯一、关联不重复、媒体路径安全且条目存在），全部通过才返回 `BackupPackage`；`previewMerge` 统计覆盖数；`importPackage` 在一个 `db.transaction` 里写全部表，删除按子→父顺序（不依赖外键级联）。
- 平台边缘（`lib/data/backup/backup_platform.dart` + `providers.dart`）：`BackupFilePicker`（file_picker 生产适配，把不可伪造的 `PlatformFile` 包装成 `PickedBackupFile{name, bytes}`）、`BackupTempFileWriter`（path_provider 临时目录 + 时间戳文件名）、`BackupSharer`（share_plus 的 `SharePlus.instance.share(ShareParams(files: [XFile(path, mimeType: 'application/zip')]))`）；三者在 `pumpRoostApp` 是可选参数（既有调用保持兼容），界面测试用 `test/support/fake_backup_platform.dart`。
- 设置页（`lib/ui/settings_page.dart`）保留 `SettingsPage`：列表项「导出备份」「导入备份」；导出成功/失败 SnackBar；导入依次为选文件 → 解码校验（失败弹「无法导入」并显示具体原因）→ 选择「整体覆盖 / 合并 / 取消」→ 合并时弹「将覆盖 X 条房源、Y 条媒体，分组按名称合并。确定继续吗？」确认/取消 → 成功后 SnackBar「导入完成」。文案全部走 slang（`zh.i18n.json` 及生成的 `strings.g.dart` / `strings_zh.g.dart`）。
- 媒体存储（`lib/data/media/media_file_store.dart`）：新增 `writeAt(相对路径, 字节)`（安全写回、创建父目录、同名覆盖）与 `clearMedia()`（只删 `<root>/media`，保留数据库等其它文件）；抽出 `isSafeMediaRelativePath`，`resolveFile`/`writeAt` 拒绝绝对路径与任何 `..` 分段。

### 取舍与规则
- 覆盖计数口径：`overwrittenListingCount` = 现有房源 id ∩ 导入包房源 id；`overwrittenMediaCount` = 现有媒体 id ∩ 导入包媒体 id。被覆盖房源的旧子记录（包括未出现在导入包里的旧媒体行）随房源替换，不另行计入媒体覆盖数；UI 同时展示房源数与媒体数。
- 合并分组：按名称精确匹配，重名复用现有分组 id（保留其 createdAt），关联改指现有 id；名称不存在的新分组尽量保留导入 id，若导入 id 已被现有其它分组占用则分配大于现有与导入最大 id 的新 id；所有 `listingGroups` 按导入组 id → 实际组 id 映射重写，去重 `(listingId, groupId)`，关联行主键与未覆盖现有行冲突时重新分配。未出现在导入包里的现有分组保留不动。
- 合并房源/子表：按房源 id 覆盖（删除旧主行及其全部子清单/关联后按导入数据重写，保留导入的 createdAt/updatedAt 与全部字段）；额外固定费用、来源、家电、优缺点、关联行的主键与未覆盖现有行冲突时分配大于最大 id 的新 id，否则保留原 id。
- 合并媒体：按媒体 id 识别覆盖；任何现有媒体行只要 id 与导入媒体 id 相同，即使属于未被覆盖的房源也删除旧行并按导入行（含 listingId）写回，该房源会失去这条媒体；媒体文件按相对路径同名覆盖写入。
- 整体覆盖与媒体目录：清空数据库 9 张表后调用 `MediaFileStore.clearMedia()` 清空整个 `<root>/media` 目录，再按导入包实际引用的媒体路径写回（ZIP 中未被任何媒体行引用的安全条目忽略）；旧媒体文件与未跟踪的 media 文件都会被清掉，数据库文件等其它文件不受影响。
- 合并旧文件清理：被覆盖房源/被覆盖媒体行不再被引用的旧文件在写入新文件后尽力删除；仍被其它媒体行引用或属于导入包的路径不删；清理失败只留孤儿文件，不影响导入成功。
- 视频/草图：视频原文件与缩略图、户型草图 PNG 都按字节原样往返，不转码、不重新生成缩略图；`MediaKind` 用自定义 key（photo/video/floorPlan），空 `spaceTags` 与 null 区分保留。
- 导出时若数据库引用的媒体文件缺失或路径不合法，导出失败（`BackupExportException`），不生成不完整备份。
- 文件系统无事务：导入先在单个数据库事务里提交数据，事务成功后再写/清媒体文件；若写文件失败会提示导入失败，但数据库已更新（重试同一导入可恢复一致）。这是已知取舍，未做临时目录原子替换。

### 验证
- `flutter pub get --offline`：通过
- `dart run slang`、`dart run build_runner build`：生成物已提交；合并最新 `spec/roost-app`（9cd07b6，含票 11、13）后重跑两者，`git status --porcelain` 为空
- `dart format --output=none --set-exit-if-changed lib test`：通过（92 files, 0 changed）
- `flutter analyze --no-pub`：No issues found
- `flutter test --no-pub`：181 个用例全部通过（本票完成时 149：原 131 + 本票新增 18；合并票 13 后 161；合并票 11 后 181）
- 本票新增测试：
  - `test/data/backup_service_test.dart`（8 条）：导出格式/版本/枚举 key/媒体条目；9 表 + 媒体字节整体覆盖往返；版本不兼容（0/2/999 与直接构造包）拒绝且原数据不变；损坏 ZIP/缺清单/清单损坏/非法条目名（绝对路径与 `..`）/未知枚举/孤儿关联/清单非法媒体路径/缺媒体条目分类拒绝；导出缺媒体失败；合并覆盖计数/按 ID 覆盖房源与媒体/分组重名合并与 id 冲突重映射/子表与关联主键冲突/旧文件清理；无冲突合并计数为 0 与按名称复用分组；导入后新建记录不撞 id。
  - `test/data/media_file_store_test.dart`（+3 条）：`writeAt` 写回/覆盖/拒绝逃逸路径；`clearMedia` 只清 media 目录。
  - `test/ui/settings_backup_test.dart`（7 条，按可见文本定位）：设置页导出 ZIP 内容与分享调用；整体覆盖导入（清空旧数据与旧媒体）；合并导入覆盖条数提示与取消不改数据；合并确认后覆盖/分组合并重指；版本不兼容提示且原数据不变；损坏 ZIP 提示；取消选文件无副作用。

### 未验证项
- 验收项 1 的「通过系统分享面板发出」未在真机/模拟器上验证：widget 测试验证了 ZIP 字节、临时文件写入与交给 `BackupSharer`，生产适配器 `SharePlusBackupSharer` 仅通过静态分析/编译，未实际调起系统分享面板；`FilePickerBackupFilePicker`（file_picker）同样未在真机/模拟器上实际选择文件。缺少 Android/iOS 构建与运行验证。
- 真机上的大视频 ZIP 导出/导入性能与内存占用未实测。
