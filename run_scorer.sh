#!/bin/bash
# ============================================================================
# 财务打分器包装脚本 — run_scorer.sh
# ============================================================================
# 
# 用法：
#   ./run_scorer.sh full --data '{"company_name": "测试公司", ...}'
#   ./run_scorer.sh quick --symbol 000001
#   ./run_scorer.sh --file data.json
#
# ============================================================================

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
DATA_DIR="$SCRIPT_DIR/data"
OUTPUT_DIR="$SCRIPT_DIR/output"

# 创建目录
mkdir -p "$DATA_DIR"
mkdir -p "$OUTPUT_DIR"

# 解析参数
TYPE="${1:-full}"
shift

# 执行打分
python3 "$SCRIPT_DIR/../../scripts/financial_scorer.py" --type "$TYPE" "$@"
