# Roost

离线的租房房源收集、归类与比较应用（iOS 与 Android）。

## 代码生成

- 界面文案：`dart run slang`。配置在 `slang.yaml`，源文件是 `lib/i18n/*.i18n.json`。
  slang 的 build_runner 插件与本工程的 build_runner 版本不兼容，所以文案不走 `dart run build_runner build`。
- 数据库与序列化模型：`dart run build_runner build`（drift、freezed、json_serializable）。

## 验证

```sh
flutter analyze
flutter test
```
