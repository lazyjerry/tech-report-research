[繁體中文](README.md) | [English](README_EN.md) | [简体中文](README_CN.md) | 日本語 | [한국어](README_KR.md)

# tech-report-research

このプロジェクトは、「科技服務資訊週記」の skill、仕様、テンプレートを管理し、調査フローを繰り返し実行できるようにするためのものです。最終的には、繁體中文と台湾で一般的な表現を用いた技術レポートを安定して出力できます。

この repo には、調査フローに必要なコアスクリプト、テンプレート、参照ドキュメントが組み込まれており、原則として単独で動作します。

## プロジェクトの目的

- 技術週報の調査フローを定義します
- レポート構成、分類、引用ルールを固定します
- そのまま使えるレポートテンプレートを提供します
- この repo における調査タスクの成果物形式を統一します

## 現在の内容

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

## ファイル説明

- `SKILL.md`：「この skill をいつ使うか」「この repo の調査フローをどう開始するか」「調査タスクをどう引き渡すか」を定義します。
- `assets/`：タスク初期化に必要な prompt、task_plan、notes、source、knowledge のテンプレートと、正式なレポートテンプレートを含みます。
- `scripts/`：タスク用ディレクトリの初期化と、タスク完全性の検証を行うローカルスクリプトです。
- `references/`：正式仕様、ディレクトリ構成、実行ルール、ナレッジベース規約をまとめています。

## 使い方

1. このプロジェクトを「科技服務資訊週記」タスクの仕様ソースとして使います。
2. `sh scripts/init-session.sh . weekly-tech-report` を実行し、対応するタスクディレクトリと作業ファイルを作成します。
3. `references/report-spec.md` に従って、直近 15 日間の技術情報ソースを収集します。
4. まず候補情報を `source.md` に整理し、その後テンプレートに沿って `report.md` を完成させます。
5. 必要に応じて検証スクリプトを実行し、タスクファイルが編集済みかつ完全であることを確認します。
6. 最終成果物を `tech/{指定日期}/` にコピーします。

## 想定される成果物

調査フローの完了後、通常は次の 2 種類のファイルが生成されます。

- 中間作業ファイル：`docs/tech-report-research/[任務名稱]-[流水號]/` 配下の `prompt.md`、`task_plan.md`、`notes.md`、`source.md`、`report.md`
- 最終成果物：`tech/{指定日期}/` 配下の週記、ソース整理、計画、メモ、参考資料

## 執筆原則

- 内容は繁體中文と台湾で一般的な表現を使う必要があります
- 採用するソースは、直近 15 日以内で日付を確認できるものに限ります
- レポートは仕様で定義された必須分類を少なくとも含める必要があります
- 本文中の引用番号は参考資料表の番号と一致している必要があります

## メンテナンス方針

- レポート構成を変える場合は、まず `assets/weekly-report-template.md` を更新します
- 調査ルールを変える場合は、`references/report-spec.md` を更新します
- ワークフローを変える場合は、`SKILL.md` と `scripts/` を更新します

## 単独動作の範囲

現在この repo には、次のものが含まれています。

- タスク初期化スクリプト
- タスクファイル検証スクリプト
- 調査計画、メモ、ソース整理、ナレッジベースのテンプレート
- 技術週報テンプレートと正式仕様

そのため、この repo 内で `sh scripts/init-session.sh . weekly-tech-report` を実行するだけで、完全な調査タスクの骨組みを作成できます。