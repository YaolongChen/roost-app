# 领域文档

工程技能在探索代码库时如何读本仓库的领域文档。

## 探索前先读

- 根目录的 **`GLOSSARY.md`**；如果存在 **`GLOSSARY-MAP.md`**，按它指向的每个上下文各读一份相关的 `GLOSSARY.md`
- **`docs/adr/`**：读与你正要动的区域相关的 ADR。多上下文仓库还要看 `src/<上下文>/docs/adr/`

这些文件不存在时，**照常继续**。不要提示缺失，也不要事先建议创建。`/domain-modeling` 技能（经 `/grill-with-docs` 和 `/improve-codebase-architecture` 进入）会在术语或决策真正定下来时才创建它们。

## 文件结构

单上下文仓库（多数情况）：

```
/
├── GLOSSARY.md
├── docs/adr/
│   ├── 0001-…
│   └── 0002-…
└── lib/
```

多上下文仓库（根目录有 `GLOSSARY-MAP.md`）：

```
/
├── GLOSSARY-MAP.md
├── docs/adr/                          ← 系统级决策
└── src/
    ├── ordering/
    │   ├── GLOSSARY.md
    │   └── docs/adr/                 ← 上下文内的决策
    └── billing/
```

## 用词汇表里的词

输出里提到领域概念时（票据标题、重构提案、假设、测试名），用 `GLOSSARY.md` 里定义的词。不要漂移到词汇表明确避免的同义词。

需要的概念词汇表里还没有，这是一个信号：要么你在发明项目不用的词（重新想想），要么确实有缺口（记下来交给 `/domain-modeling`）。

## 标出与 ADR 的冲突

输出与现有 ADR 矛盾时，明确指出，不要悄悄覆盖：

> _与 ADR-0007 冲突（……），但值得重新讨论，因为……_
