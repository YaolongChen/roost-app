## Agent skills

### Issue tracker

票据和 spec 是 `.scratch/<功能>/` 下的本地 Markdown 文件。见 `docs/agents/issue-tracker.md`。

### Triage labels

沿用默认的五个 triage 角色标签。见 `docs/agents/triage-labels.md`。

### Domain docs

单上下文：根目录 `GLOSSARY.md` + `docs/adr/`。见 `docs/agents/domain.md`。

### 提交与 CI

master 受保护：改动走分支加 PR，`.github/workflows/ci.yml` 里的 `check` 通过后再合并。

## 工具

- 读包的源码：`flutter pub add` 之后直接读 pub 缓存里的 `%LOCALAPPDATA%\Pub\Cache\hosted\pub.dev\<包>-<版本>`。
- 查包的版本、发布时间、依赖：请求 `https://pub.dev/api/packages/<名字>`；网页搜索只用来找候选名字。
- 提 PR：CI 结束后用 `gh pr edit --body` 把实际输出写进描述，再合并。
- 改分支保护或 CI：先让手头改动落地、CI 稳定下来。
