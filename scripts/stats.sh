#!/bin/bash

# 行数统计脚本
# ./scripts/stats.sh

echo "=========================================="
echo "📊 项目行数统计"
echo "=========================================="

RED='\033[0;31m'
YELLOW='\033[1;33m'
GREEN='\033[0;32m'
NC='\033[0m'

echo ""
echo "📄 文档统计"
echo "------------------------------------------"

warning=0
while IFS= read -r file; do
    lines=$(wc -l < "$file")
    name=$(basename "$file")
    
    # 根据文件名确定限制
    case "$name" in
        INDEX.md) limit=100 ;;
        CONTEXT.md) limit=500 ;;
        TASKS.md) limit=250 ;;
        *) limit=300 ;;
    esac
    
    if [ "$lines" -gt "$limit" ]; then
        echo -e "${RED}⚠️  $file: $lines 行 (超限 $limit)${NC}"
        warning=$((warning + 1))
    elif [ "$lines" -gt $((limit * 80 / 100)) ]; then
        echo -e "${YELLOW}⚡ $file: $lines 行 (接近 $limit)${NC}"
    fi
done < <(find docs .claude -name "*.md" -type f 2>/dev/null | sort)

if [ "$warning" -eq 0 ]; then
    echo -e "${GREEN}✓  文档均在限制内${NC}"
fi

echo ""
echo "💻 代码统计 (>400行显示)"
echo "------------------------------------------"

code_warning=0
while IFS= read -r file; do
    lines=$(wc -l < "$file")
    
    if [ "$lines" -gt 500 ]; then
        echo -e "${RED}⚠️  $file: $lines 行 (超限500，需拆分)${NC}"
        code_warning=$((code_warning + 1))
    elif [ "$lines" -gt 400 ]; then
        echo -e "${YELLOW}⚡ $file: $lines 行${NC}"
    fi
done < <(find src -name "*.ts" -o -name "*.tsx" -o -name "*.vue" -o -name "*.js" 2>/dev/null | sort)

if [ "$code_warning" -eq 0 ]; then
    echo -e "${GREEN}✓  代码均在限制内${NC}"
fi

echo ""
echo "=========================================="
if [ "$warning" -gt 0 ] || [ "$code_warning" -gt 0 ]; then
    echo -e "${RED}⚠️  存在超限文件${NC}"
    exit 1
else
    echo -e "${GREEN}✅ 全部正常${NC}"
    exit 0
fi
