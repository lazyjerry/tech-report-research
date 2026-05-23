[繁體中文](README.md) | [English](README_EN.md) | 简体中文 | [日本語](README_JP.md) | [한국어](README_KR.md)

# tech-report-research

这个项目用于维护“科技服务资讯周记”的 skill、规范与模板，让研究流程可以重复执行，并稳定产出使用繁体中文、台湾用语撰写的科技报告。

这个 repo 已内置研究流程所需的核心脚本、模板与参考文档，原则上可以独立运行。

## 项目用途

- 定义科技周报的研究流程
- 固定报告结构、分类与引用规则
- 提供可直接套用的报告模板
- 统一本 skill 研究任务的交付格式

## 当前内容

```text
.
├── SKILL.md
├── assets/
│   ├── weekly-report-template.md
│   ├── prompt.md
│   ├── task_plan.md
│   ├── notes.md
│   ├── source.md
│   ├── knowledge-index.md
│   └── knowledge.md
├── scripts/
│   ├── init-session.sh
│   ├── validate-task-files.sh
│   └── validate-task-completion.sh
└── references/
    ├── report-spec.md
    ├── file-structure.md
    ├── rules.md
    └── knowledge-base.md
```

## 文件说明

- `SKILL.md`：定义这个 skill 何时使用、如何启动本 skill 的研究流程，以及研究任务的交付流程。
- `assets/`：任务初始化所需的 prompt、task_plan、notes、source、knowledge 模板，以及正式报告模板。
- `scripts/`：初始化任务目录与验证任务完整性的本地脚本。
- `references/`：正式规范、目录结构、执行规则与知识库规范。

## 使用方式

1. 将这个项目作为“科技服务资讯周记”任务的规范来源。
2. 执行 `sh scripts/init-session.sh . weekly-tech-report`，建立对应的任务目录与工作文件。
3. 按照 `references/report-spec.md` 收集近 15 天的科技资讯来源。
4. 先将候选资料整理到 `source.md`，再依模板完成 `report.md`。
5. 视需要执行验证脚本，确认任务文件已经编辑且完整。
6. 将最终成果复制到 `tech/{指定日期}/`。

## 预期产出

研究流程完成后，通常会产生两类文件：

- 中间工作文件：`docs/tech-report-research/[任务名称]-[流水号]/` 下的 `prompt.md`、`task_plan.md`、`notes.md`、`source.md`、`report.md`
- 最终交付物：`tech/{指定日期}/` 下的周记、来源整理、计划、笔记与参考资料

## 撰写原则

- 内容必须使用繁体中文与台湾用语
- 仅采用近 15 天内且日期可验证的来源
- 报告至少涵盖规范列出的必要分类
- 正文引用编号需与参考资料表一致

## 维护建议

- 若报告结构调整，优先更新 `assets/weekly-report-template.md`
- 若研究规则变更，更新 `references/report-spec.md`
- 若工作流改动，更新 `SKILL.md` 与 `scripts/`

## 独立运行范围

当前这个 repo 已包含：

- 任务初始化脚本
- 任务文件验证脚本
- 研究计划、笔记、来源整理与知识库模板
- 科技周报模板与正式规范

因此只要在这个 repo 内执行 `sh scripts/init-session.sh . weekly-tech-report`，就能建立完整的研究任务骨架。