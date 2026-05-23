繁體中文 | [English](README_EN.md) | [简体中文](README_CN.md) | [日本語](README_JP.md) | [한국어](README_KR.md)

# tech-report-research

這個專案用來維護「科技服務資訊週記」的 skill、規格與模板，讓研究流程可重複執行，並固定產出繁體中文、以台灣用語撰寫的科技報告。

這個 skill 已內建研究流程需要的核心腳本、範本與參考文件，原則上可獨立運作。

## 專案用途

- 定義科技週報的研究流程
- 固定報告結構、分類與引用規則
- 提供可直接套用的報告模板
- 統一這個 skill 的研究任務交付格式

## 目前內容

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

## 檔案說明

- `SKILL.md`：定義這個 skill 何時使用、如何啟動 skill 內建的研究流程，以及研究任務的交付流程。
- `assets/`：任務初始化需要的 prompt、task_plan、notes、source、knowledge 範本，以及正式報告模板。
- `scripts/`：初始化任務資料夾與驗證任務完整性的本地腳本。
- `references/`：正式規格、檔案結構、執行規則與知識庫規範。

## 使用方式

1. 以這個專案作為「科技服務資訊週記」任務的規格來源。
2. 執行 `sh scripts/init-session.sh . weekly-tech-report`，在 `docs/tech-report-research/[任務名稱]-[流水號]/` 建立對應任務資料夾與工作檔案。
3. 依 `references/report-spec.md` 蒐集近 15 天的科技資訊來源。
4. 先將候選資料整理到 `docs/tech-report-research/[任務名稱]-[流水號]/source.md`，再依模板完成 `docs/tech-report-research/[任務名稱]-[流水號]/report.md`。
5. 視需要執行驗證腳本，確認任務檔案已編輯且完整。
6. 將最終成果複製到 `tech/{指定日期}/`。

## 預期產出

研究流程完成後，通常會產生兩類檔案：

- 中介工作檔：`docs/tech-report-research/[任務名稱]-[流水號]/` 下的 `prompt.md`、`task_plan.md`、`notes.md`、`source.md`、`report.md`
- 最終交付物：`tech/{指定日期}/` 下的週記、來源整理、計畫、筆記與參考資料

## 撰寫原則

- 內容必須使用繁體中文與台灣用語
- 僅採用近 15 天內且日期可驗證的來源
- 報告至少涵蓋規格列出的必要分類
- 內文引用編號需與參考資料表一致

## 維護建議

- 若報告結構調整，優先更新 `assets/weekly-report-template.md`
- 若研究規則變更，更新 `references/report-spec.md`
- 若工作流改動，更新 `SKILL.md` 與 `scripts/`

## 獨立運作範圍

目前這個 repo 已包含：

- 任務初始化腳本
- 任務檔案驗證腳本
- 研究計劃、筆記、來源整理與知識庫範本
- 科技週報模板與正式規格

因此只要在這個 repo 內執行 `sh scripts/init-session.sh . weekly-tech-report`，就能建立完整的研究任務骨架。