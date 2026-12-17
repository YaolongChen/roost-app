## 技术栈
- Flutter SDK: 3.50.3 | Dart SDK: 3.14.3+
- State Management: `flutter_riverpod`
- JSON Serialization: `json_serializable`
- Local Store: `drift`, `shared_preferences`
- Localization / Internationalization (i18n): `slang`

## Agent skills

### Issue tracker

票据和 spec 是 `.scratch/<功能>/` 下的本地 Markdown 文件。见 `docs/agents/issue-tracker.md`。

### Triage labels

沿用默认的五个 triage 角色标签。见 `docs/agents/triage-labels.md`。

### Domain docs

单上下文：根目录 `GLOSSARY.md` + `docs/adr/`。见 `docs/agents/domain.md`。

### 提交与 CI

master 受保护：改动走分支加 PR，`.github/workflows/ci.yml` 里的 `check` 通过后再合并。

## Tooling
- 格式化: `dart format`
- 静态语法分析: `flutter analyze`
- 国际化文本生成: `dart run slang`
- Codegen: `dart run build_runner build`
- Unit/Widget Tests: `flutter test`
- 本机 Windows 上 `flutter` 会写 Flutter SDK 缓存和 Android SDK；受限沙箱里可能无输出卡住，要用有完整文件访问权限的会话运行。
