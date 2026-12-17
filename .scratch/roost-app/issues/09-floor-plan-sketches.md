# 09: 户型草图

**What to build:** 房源可以存多张户型草图。草图有两种来源：在应用内的白板上手绘（画笔、橡皮、撤销、重做、清空、插入尺寸文字），保存为 PNG；从相册导入图片。白板不做在图片上编辑标注。

**Blocked by:** 08 照片与视频

**Status:** ready-for-agent

- [x] 能在白板上画线、擦除、撤销、重做、清空，并能插入尺寸文字。
- [x] 保存后草图出现在房源详情里，一个房源可以存多张。
- [ ] 能从相册导入图片作为草图。
- [x] 删除草图后数据库记录和沙盒里的文件都被清掉。

## Comments

实现要点：

- 领域层 `lib/domain/floor_plan_sketch.dart`：`SketchTool`（画笔、橡皮）、`SketchPoint`、`SketchStroke`、`SketchLabel` 和 `FloorPlanSketch`。内容按画下的顺序记在一份列表里，橡皮也是其中一笔；撤销、重做、清空按整份内容快照来回退；空白文字和没有点的一笔不入栈，也不占撤销步骤。领域层不依赖 Flutter，草图坐标用自己的 `SketchPoint`。
- 渲染 `lib/ui/floor_plan_renderer.dart`：草图的逻辑尺寸是 800×600，`paintFloorPlanSketch` 既画屏幕上的画布也画要存的那张图，两处画法一致；`renderFloorPlanPng` 用 `PictureRecorder` 渲染成 1600×1200 的 PNG 字节。画笔线宽 3、橡皮线宽 18（逻辑像素），橡皮用纸的颜色盖掉画过的地方。
- 白板页 `lib/ui/floor_plan_sketch_page.dart`：画笔/橡皮分段按钮、撤销、重做、清空、插入尺寸文字。尺寸文字先弹窗输入（空白不能确认），确认后点一下画布放置；空白草图不能保存。保存时把 PNG 字节写进沙盒，把 `MediaDraft(kind: floorPlan)` 交回表单；返回时表单已经不在的话，删掉刚写下的文件。画布用语义标签「户型草图画布」标出来，测试按这个标签定位并取矩形。
- `MediaFileStore.writeBytes(bytes, extension:)`：把内存里的字节写成 `media/<微秒>_<序号><扩展名>`，返回 `/` 分隔的相对路径，每次都挑新文件名、不覆盖已有媒体；`copyInto` 与它共用挑新文件名的逻辑。
- `MediaSource` 新增 `pickFloorPlans({origin})`：`ImagePickerMediaSource` 里相机用 `pickImage`、相册用 `pickMultiImage`，返回的 `PickedMediaFile.kind` 是 `floorPlan`；`MediaImporter` 对非视频不取缩略图，草图原样复制进沙盒。
- 表单「多媒体与主观决策」里新增「户型草图」区块：手绘草图、拍摄草图、从相册导入草图三个按钮；照片视频和草图分成两个列表，草图卡片没有空间标签和封面操作。草图在导入或保存时写进沙盒并加进内存草稿，在表单里移除或放弃表单时立刻删文件（沿用票 08 的清理规则）。
- 详情页没有改：票 08 已经把户型草图分成一组（`MediaFloorPlanGroup`），能点开查看和删除。
- 新文案进 `lib/i18n/zh.i18n.json` 的 `floorPlan.*`，重新生成了 slang 代码。

取舍与说明：

- 橡皮是「用纸的颜色盖掉」而不是从草图里删点：撤销一次能整笔退回，规则简单；代价是擦过的地方在图上是白底。
- 尺寸文字是「先输入、再点画布放置」，不做拖动调整；放错了撤销再放。
- 白板只画新草图，不在已有图片上标注（票面要求）；导入的图片原样复制，不能进白板编辑。
- 草图来源按 spec 故事 34 做了拍照和相册两个入口，票面验收只写了相册。
- 空白草图不能保存，避免存下一张白纸。
- 存下来的 PNG 是 1600×1200 的不透明白底图。

验证：`dart run slang`、`dart run build_runner build` 后生成物与提交一致；`dart format --output=none --set-exit-if-changed lib test` 通过；`flutter analyze --no-pub` 无问题；`flutter test --no-pub` 118 个用例全部通过（票 08 时 103 个）。新增测试：

- `test/domain/floor_plan_sketch_test.dart`（6 个）：画笔与橡皮按顺序记录；撤销退掉最后一笔、重做拿回来；撤销后画新的一笔丢掉重做；没有可撤销或可重做的内容时什么都不做；清空能撤销回清空前、空白草图清空不占撤销步骤；插入的尺寸文字去首尾空白并记在指定位置；空白文字和没有点的一笔不入栈。
- `test/data/media_file_store_test.dart` 新增 2 个：把 PNG 字节写进沙盒的 media 目录并返回相对路径；每次写入路径不同、不覆盖已有文件。
- `test/ui/floor_plan_test.dart`（7 个，界面缝）：白板手绘一笔并保存，草图出现在详情页、PNG 写进沙盒且图里有深色像素；清空、撤销、重做按整份内容来回退（用「空白草图存不下来」观察）；插入尺寸文字（空白不能确认、填好后点画布放置、存下来的图里有文字）；选橡皮拖过画好的线，存下来的图里那段线被擦掉；拍摄草图和从相册导入草图，一个房源存两张、文件原样复制、没有缩略图也不能当封面；详情页删除草图后记录和文件都清掉、另一张不受影响；白板没保存就返回不留文件，表单里移除新画的草图或放弃表单时文件被清掉。

未验证：

- 没有在真机或模拟器上运行：白板的触摸手感、真实相册和相机授权、`image_picker` 的返回与临时文件行为都没有验证。
- 验收第 3 条「能从相册导入图片作为草图」只由假的媒体来源覆盖了流程与落盘，真实相册选择没有验证，按 `CODING_STANDARDS.md`「没有验证的验收项不勾」保持未勾。
- 没有跑 Android/iOS 构建。
