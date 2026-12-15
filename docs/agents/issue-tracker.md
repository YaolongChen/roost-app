# 票据系统：本地 Markdown

本仓库的票据和 spec 是 `.scratch/` 下的 Markdown 文件。

## 约定

- 每个功能一个目录：`.scratch/<功能-slug>/`
- spec 是 `.scratch/<功能-slug>/spec.md`
- 实现票据每张一个文件：`.scratch/<功能-slug>/issues/<NN>-<slug>.md`，从 `01` 起编号；不要把多张票写进同一个文件
- triage 状态记在票据文件靠上的 `Status:` 一行（取值见 `triage-labels.md`）
- 评论和对话历史追加在文件末尾的 `## Comments` 标题下

## 当技能说"发布到票据系统"时

在 `.scratch/<功能-slug>/` 下新建文件（目录不存在就创建）。

## 当技能说"取相关票据"时

读取被引用路径对应的文件。用户通常会直接给路径或票据编号。

## Wayfinder 操作

供 `/wayfinder` 使用。**地图**是一个文件，每张票一个**子文件**。

- **地图**：`.scratch/<工程>/map.md`（正文是 备注 / 已定决策 / 迷雾）
- **子票据**：`.scratch/<工程>/issues/NN-<slug>.md`，从 `01` 起编号，正文是问题。`Type:` 一行记录类型（`research` / `prototype` / `grilling` / `task`）；`Status:` 一行记录 `claimed` / `resolved`
- **阻塞**：靠上的 `Blocked by: NN, NN` 一行。列出的文件全部为 `resolved` 时该票解除阻塞
- **前沿**：扫描 `.scratch/<工程>/issues/`，找出未关闭、未阻塞、未认领的票；编号小的优先
- **认领**：先设 `Status: claimed` 并保存，再开始工作
- **解决**：在 `## Answer` 标题下追加答案，设 `Status: resolved`，然后在 `map.md` 的 `## Decisions so far` 标题下加一条上下文指针（要点 + 链接）
