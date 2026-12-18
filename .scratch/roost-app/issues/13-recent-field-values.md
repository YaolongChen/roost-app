# 13: 最近用过的值快捷选择

**What to build:** 录入表单里，付款方式（押金月数、付款周期月数）、水费与电费的计费方式和单价、中介费类型与数值、房源来源的平台可以从「最近用过的值」里快捷选择，少打字、少出错。快捷值取自最近更新的房源里已经填过的值，不另存预设，也不改数据库结构。没有历史值时这些字段保持普通输入；快捷值只是建议，仍然可以直接输入或选择其他值。

**Blocked by:** 03 基础概况与区位、房屋物理参数的录入与详情；04 费用与租约条款与派生指标

**Status:** ready-for-agent

- [x] 付款方式（押金月数、付款周期月数）、水费与电费的计费方式和单价、中介费类型与数值、房源来源的平台都能从最近用过的值里快捷选择。
- [x] 最近用过的值取自最近更新的房源，不另存预设；没有历史值时不影响正常录入。
- [x] 快捷值只是建议，仍然可以输入或选择其他值。
- [x] 界面缝的测试覆盖：先保存一条填过这些字段的房源，再新建房源时可以选到上一次用过的值。

## Comments

### 实现要点

- 领域纯函数 `lib/domain/recent_field_values.dart`：`extractRecentFieldValues` 从按最近更新顺序排列的房源快照中抽取快捷值。
  - 抽样范围：不额外限制房源条数，遍历全部房源（按 `updatedAt DESC, id DESC`）；每个字段各自独立从最近房源往前找，跳过未填值。
  - 去重与顺序：同一字段内相同的值只保留第一次出现（最近一次使用的位置）；来源平台去掉首尾空白后按字面去重，空白忽略；同一房源的多条来源按 `position` 升序。
  - 上限：每个字段最多 5 个不同值（`recentFieldValueLimit = 5`）。
  - 目标字段：`depositMonths`、`paymentCycleMonths`、`waterBillingMethod`、`waterUnitPrice`、`electricityBillingMethod`、`electricityUnitPrice`、`agencyFeeType`、`agencyFeeValue`、来源平台 `ListingSourceDraft.platform`。
- 数据层与 provider：`ListingRepository.getRecentFieldValues()` 从 `listings` 与 `listing_sources` 现读现算，不建表、不改 schema、不用 SharedPreferences；`providers.dart` 新增 `recentFieldValuesProvider`（`FutureProvider.autoDispose`），每次打开表单读取最新数据。
- UI（`lib/ui/listing_form_page.dart`）：
  - 目标字段控件下方显示「最近用过」标签与一排 `ActionChip`（值文本与输入框/下拉格式一致）；无历史值时完全不渲染，控件保持原样；保留原有带 label 的 `TextFormField` / `DropdownButtonFormField`。
  - 每个快捷项带 tooltip「最近用过的<字段名>：<值>」（例如「最近用过的押金月数：2」「最近用过的水费计费方式：民用」「最近用过的平台：贝壳」），便于理解与按可见文本/tooltip 定位测试；未新增「清空」tooltip。
  - 选中标量快捷值：同步 `_draft`、数字输入框 controller 文本；枚举通过 `_updateField` + `setState` 让下拉按新 `initialValue` 刷新。来源平台在每条来源行内展示快捷值，选中只改该行 `source.platform` 与对应 controller，不动链接/备注。编辑已有房源时同样可用（历史包含该房源自身已填值）。
- 文案：`zh.i18n.json` 新增 `listingForm.recentValues`（最近用过）、`listingForm.recentValueTooltip`（最近用过的$field：$value），已运行 `dart run slang` 并提交 `strings.g.dart`、`strings_zh.g.dart`。

### 验证

- `flutter test --no-pub`：143 条全部通过（基线 131 + 新增 12：领域 5、数据层 3、界面 4）。
  - 领域：`test/domain/recent_field_values_test.dart`（各字段独立抽取、最近优先、去重保留首次、每字段上限 5 个、平台 trim 与忽略空白）。
  - 数据层：`test/data/recent_field_values_repository_test.dart`（空库、按最近更新排序、重新保存前置、字段独立去重、来源位置顺序与空值忽略）。
  - 界面：`test/ui/listing_recent_values_test.dart`（保存含 9 个字段的房源后新建可选到上次值；无历史值不显示快捷值且正常录入；快捷值只是建议可另填/另选；编辑时可用且平台按行生效）。
- `flutter analyze --no-pub`：No issues found。
- `dart format --output=none --set-exit-if-changed lib test`：77 files (0 changed)。

### 未验证项

- 未在真机/模拟器上手工点选验证（仅 widget 测试视口 800×600 / 800×1600）；完整 Android 构建当前在 CI 中禁用，本票无构建/启动类验收项，未跑构建。
- 未专门验证小屏/大字号下快捷值换行后的视觉效果。
