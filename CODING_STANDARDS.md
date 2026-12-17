# 编码规范

审查时读这份文件。能写成自动检查的规则不放这里。

## 验收

- 验收项里写「能启动」或「能构建」的，票据里要附一次构建或启动的输出。widget 测试只证明界面逻辑，不证明应用能构建。
- 没有验证的验收项不勾，在票里写明缺什么。

## 分层与序列化

这两条写在 spec 的「架构」和「数据模型」两节，审查时按它们核对：

- 领域层和数据层不依赖 slang；枚举的界面标签放在 UI 层。
- 枚举序列化用自定义 key，不用 slang 的翻译文本。

## 测试

- widget 测试按用户可见的文本、tooltip 或语义标签定位控件，不按项目内部组件类型定位（如 `find.byType(ListingCard)`）。
- 输入框用 `test/support/form_helpers.dart` 的 `textField(label)` / `dropdownField(label)` 按可见标签定位；断言某个字段不可编辑时用 `textFieldSemantics(label)` 查语义树。
