#!/bin/sh
# 驗證科技週報研究任務資料夾是否完整

set -e

WORKSPACE_PATH="${1:-.}"
TASK_FOLDER_NAME="${2:-}"
REQUIRED_FILES="prompt.md task_plan.md notes.md source.md report.md"

if [ -z "$TASK_FOLDER_NAME" ]; then
    echo "❌ 錯誤：請提供任務資料夾名稱"
    echo ""
    echo "用法: sh validate-task-completion.sh <工作區路徑> <任務名稱-流水號>"
    echo "範例: sh validate-task-completion.sh /path/to/project weekly-tech-report-001"
    exit 1
fi

TASK_FOLDER="$WORKSPACE_PATH/docs/tech-report-research/$TASK_FOLDER_NAME"

if [ ! -d "$WORKSPACE_PATH" ]; then
    echo "❌ 錯誤：工作區路徑不存在: $WORKSPACE_PATH"
    exit 1
fi

if [ ! -d "$TASK_FOLDER" ]; then
    echo "❌ 錯誤：任務資料夾不存在: $TASK_FOLDER"
    echo ""
    echo "請確認任務名稱-流水號是否正確: $TASK_FOLDER_NAME"
    exit 1
fi

echo "📁 檢查任務資料夾: $TASK_FOLDER_NAME"
echo "   路徑: $TASK_FOLDER"
echo ""

MISSING_COUNT=0
FOUND_COUNT=0

for FILE in $REQUIRED_FILES; do
    FILE_PATH="$TASK_FOLDER/$FILE"

    if [ -f "$FILE_PATH" ]; then
        if [ -s "$FILE_PATH" ]; then
            echo "✅ $FILE"
            FOUND_COUNT=$((FOUND_COUNT + 1))
        else
            echo "⚠️  $FILE （檔案為空）"
            MISSING_COUNT=$((MISSING_COUNT + 1))
        fi
    else
        echo "❌ $FILE （檔案不存在）"
        MISSING_COUNT=$((MISSING_COUNT + 1))
    fi
done

echo ""
TOTAL_FILES=$(echo $REQUIRED_FILES | wc -w | tr -d ' ')

if [ "$MISSING_COUNT" -eq 0 ]; then
    echo "✅ 任務檔案完整 ($FOUND_COUNT/$TOTAL_FILES)"
    echo ""
    echo "📋 任務資料夾內容："
    ls -la "$TASK_FOLDER"
    exit 0
fi

echo "❌ 任務檔案不完整 ($FOUND_COUNT/$TOTAL_FILES)"
echo ""
echo "缺少 $MISSING_COUNT 個必要檔案，請補齊後再次驗證。"
exit 1