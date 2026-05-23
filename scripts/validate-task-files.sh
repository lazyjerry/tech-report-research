#!/bin/sh
# 驗證任務檔案是否已依本 skill 模板完成基本編輯

set -e

TASK_FOLDER="${1:-.}"
SKILL_DIR="$(cd "$(dirname "$0")/.." && pwd)"

if [ ! -d "$TASK_FOLDER" ]; then
    echo "❌ 錯誤：任務資料夾不存在: $TASK_FOLDER"
    exit 1
fi

TEMPLATE_PROMPT="$SKILL_DIR/assets/prompt.md"
TEMPLATE_TASK_PLAN="$SKILL_DIR/assets/task_plan.md"

TASK_PROMPT="$TASK_FOLDER/prompt.md"
TASK_PLAN="$TASK_FOLDER/task_plan.md"

ERRORS=0

if [ ! -f "$TASK_PROMPT" ]; then
    echo "❌ prompt.md 不存在"
    ERRORS=$((ERRORS + 1))
elif diff -q "$TEMPLATE_PROMPT" "$TASK_PROMPT" > /dev/null 2>&1; then
    echo "❌ prompt.md 尚未編輯（與範本相同）"
    ERRORS=$((ERRORS + 1))
else
    echo "✅ prompt.md 已編輯"
fi

if [ ! -f "$TASK_PLAN" ]; then
    echo "❌ task_plan.md 不存在"
    ERRORS=$((ERRORS + 1))
elif diff -q "$TEMPLATE_TASK_PLAN" "$TASK_PLAN" > /dev/null 2>&1; then
    echo "❌ task_plan.md 尚未編輯（與範本相同）"
    ERRORS=$((ERRORS + 1))
else
    echo "✅ task_plan.md 已編輯"
fi

echo ""

if [ $ERRORS -gt 0 ]; then
    echo "⚠️  請先編輯上述檔案後再繼續"
    exit 1
fi

CHECKPOINT='  - [ ] ✅ 階段檢核：更新 notes.md → task_plan.md'

if grep -q "階段檢核" "$TASK_PLAN"; then
    echo "✅ 驗證通過，可以開始執行任務"
    exit 0
fi

awk -v checkpoint="$CHECKPOINT" '
BEGIN { in_stage = 0; buffer = "" }

/^- \[[ x]\] 階段 [0-9]+/ {
    if (in_stage && buffer != "") {
        printf "%s", buffer
        print checkpoint
        buffer = ""
    }
    in_stage = 1
    print
    next
}

/^  / {
    if (in_stage) {
        buffer = buffer $0 "\n"
        next
    }
    print
    next
}

{
    if (in_stage && buffer != "") {
        printf "%s", buffer
        print checkpoint
        buffer = ""
        in_stage = 0
    }
    print
}

END {
    if (in_stage && buffer != "") {
        printf "%s", buffer
        print checkpoint
    }
}
' "$TASK_PLAN" > "${TASK_PLAN}.tmp"

mv "${TASK_PLAN}.tmp" "$TASK_PLAN"
echo "✅ 已自動插入階段檢核點"
echo "✅ 驗證通過，可以開始執行任務"
exit 0