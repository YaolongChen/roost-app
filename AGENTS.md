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
- 集成实现（`/implement-spec` 等）的 PR：`check` 通过、用 `gh pr edit --body` 把实际输出写进描述后直接 squash 合并 master，不停在 ready for review；合并后用补记 PR 把合并提交与 CI 运行号写回票据。

## Tooling
- 格式化: `dart format`
- 静态语法分析: `flutter analyze`
- 国际化文本生成: `dart run slang`
- Codegen: `dart run build_runner build`
- Unit/Widget Tests: `flutter test`
- 本机 Windows 上 `flutter` 会写 Flutter SDK 缓存和 Android SDK；受限沙箱里可能无输出卡住，要用有完整文件访问权限的会话运行。
- 并行 worktree：新 worktree 先 `flutter pub get --offline`；bash 默认目录是主 checkout，不是 worktree。切到 worktree 后同一条命令里不要再做写/删（安全策略会拦），git 写操作用 `git -C <worktree> ...`。
- 临时文件用 `mavis-trash <路径>` 删除（`Remove-Item` 会被拦）。
- 合并冲突落在生成文件（`*.g.dart`、`*.freezed.dart`）时不手改：解决源文件后重跑 `dart run slang` / `dart run build_runner build`。
