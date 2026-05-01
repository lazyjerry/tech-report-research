# 關鍵原則

本文件描述執行科技週報任務時的核心原則與反模式。

## 路徑描述規範

報告或檔案中描述路徑時，一律以專案根目錄作為相對位置。

✅ 正確：`references/report-spec.md`
❌ 錯誤：`/Users/xxx/project/references/report-spec.md`

## 應避免的反模式

| 不要 | 改為 |
|------|------|
| 目標只說一次就遺忘 | 每次決策前重新讀取 task_plan.md |
| 隱藏錯誤並重試 | 將錯誤記錄到 task_plan.md |
| 將所有內容塞入上下文 | 將大量內容儲存在任務檔案 |
| 直接開始寫報告 | 先建立並更新 prompt.md、task_plan.md、notes.md、source.md |
| 先標記完成再記錄發現 | 先 notes.md，再 task_plan.md |
| 未驗證日期就納入來源 | 先確認近 15 天條件與來源可信度 |

## 待辦事項連動

1. `prompt.md` 記錄原始需求與參考文件
2. `task_plan.md` 對應各階段進度
3. `notes.md` 記錄來源、判斷與整理過程
4. `source.md` 保留候選來源與淘汰原因
5. `report.md` 僅放正式整理後內容

階段完成時的順序：

1. 更新 `notes.md`
2. 更新 `source.md` 或 `report.md`
3. 更新 `task_plan.md`
4. 如有需要，建立知識檔案並更新 `knowledge/index.md`

## 分階段任務執行規範

當任務較大時，應在 `task_plan.md` 的執行模式欄位記錄以下其一：

- 一次完成
- 分階段執行
- 部分執行

若採分階段執行，每次對話開始時都要：

1. 讀取 `task_plan.md`
2. 讀取 `notes.md`
3. 讀取 `docs/tech-report-research/knowledge/index.md`
4. 回報目前進度與下一步