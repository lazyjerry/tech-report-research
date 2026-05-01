# 檔案結構詳細說明

## 目錄結構

```text
[工作區根目錄]/
├── assets/
│   ├── prompt.md
│   ├── task_plan.md
│   ├── notes.md
│   ├── source.md
│   ├── knowledge-index.md
│   ├── knowledge.md
│   └── weekly-report-template.md
├── docs/
│   └── tech-report-research/
│       ├── knowledge/
│       │   ├── index.md
│       │   └── [topic].md
│       └── [任務名稱]-[流水號]/
│           ├── prompt.md
│           ├── task_plan.md
│           ├── notes.md
│           ├── source.md
│           └── report.md
├── references/
└── scripts/
```

## 任務命名規則

任務資料夾使用 `[任務名稱]-[流水號]` 格式。

| 情境 | 命名方式 | 範例 |
|------|----------|------|
| 新任務 | `[任務名稱]-001` | `weekly-tech-report-001` |
| 同 session 相同目的 | 沿用現有資料夾 | `weekly-tech-report-001` |
| 不同 session 相同任務 | 遞增流水號 | `weekly-tech-report-002` |

## 必要檔案清單

任務完成時必須包含以下檔案，此清單供 `scripts/validate-task-completion.sh` 驗證：

```bash
REQUIRED_FILES="prompt.md task_plan.md notes.md source.md report.md"
```

## 範本檔案

| 範本檔案 | 用途 |
|----------|------|
| `assets/prompt.md` | 任務請求範本 |
| `assets/task_plan.md` | 任務計劃範本 |
| `assets/notes.md` | 研究筆記範本 |
| `assets/source.md` | 候選來源整理範本 |
| `assets/knowledge-index.md` | 知識庫索引範本 |
| `assets/knowledge.md` | 知識檔案範本 |
| `assets/weekly-report-template.md` | 最終報告模板 |