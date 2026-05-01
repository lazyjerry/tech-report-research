#!/bin/sh
# 初始化科技週報研究任務資料夾
# 用法: sh scripts/init-session.sh <工作區根目錄> <任務名稱>

set -e

WORKSPACE_ROOT="${1:-.}"
TASK_NAME="${2:-weekly-tech-report}"
SKILL_DIR="$(cd "$(dirname "$0")/.." && pwd)"

if [ ! -d "$WORKSPACE_ROOT" ]; then
    echo "錯誤：工作區根目錄不存在: $WORKSPACE_ROOT"
    exit 1
fi

cd "$WORKSPACE_ROOT"

mkdir -p docs/tech-report-research/knowledge

EXISTING=$(ls -d docs/tech-report-research/${TASK_NAME}-[0-9][0-9][0-9] 2>/dev/null | wc -l | tr -d ' ')
NEXT_NUM=$(printf "%03d" $((EXISTING + 1)))
TASK_FOLDER="docs/tech-report-research/${TASK_NAME}-${NEXT_NUM}"

mkdir -p "$TASK_FOLDER"

cp "$SKILL_DIR/assets/prompt.md" "$TASK_FOLDER/"
cp "$SKILL_DIR/assets/task_plan.md" "$TASK_FOLDER/"
cp "$SKILL_DIR/assets/notes.md" "$TASK_FOLDER/"
cp "$SKILL_DIR/assets/source.md" "$TASK_FOLDER/"
cp "$SKILL_DIR/assets/weekly-report-template.md" "$TASK_FOLDER/report.md"

if [ ! -f "docs/tech-report-research/knowledge/index.md" ]; then
    cp "$SKILL_DIR/assets/knowledge-index.md" "docs/tech-report-research/knowledge/index.md"
    echo "✅ 建立知識庫索引: docs/tech-report-research/knowledge/index.md"
fi

echo "✅ 任務資料夾已建立: $TASK_FOLDER"
echo "   - prompt.md"
echo "   - task_plan.md"
echo "   - notes.md"
echo "   - source.md"
echo "   - report.md"
echo ""
echo "📁 完整路徑: $(pwd)/$TASK_FOLDER"