#!/usr/bin/env bash
# 下载 HuggingFace 模型到本地目录
# 用法: bash scripts/download.sh <HF模型ID> [目标目录]
# 示例: bash scripts/download.sh Qwen/Qwen4-35B-A3B ./models
set -euo pipefail

MODEL_ID="${1:?用法: download.sh <HF模型ID> [目标目录]}"
DEST="${2:-./models/$(basename "$MODEL_ID")}"

# 国内网络默认走镜像；已有 HF_ENDPOINT 时不覆盖
export HF_ENDPOINT="${HF_ENDPOINT:-https://hf-mirror.com}"

mkdir -p "$DEST"

if command -v hf >/dev/null 2>&1; then
  hf download "$MODEL_ID" --local-dir "$DEST" --resume-download
elif command -v huggingface-cli >/dev/null 2>&1; then
  huggingface-cli download "$MODEL_ID" --local-dir "$DEST" --resume-download
else
  echo "未找到 hf 或 huggingface-cli，先执行: pip install -U 'huggingface_hub[cli]'" >&2
  exit 1
fi

echo "已下载到: $DEST"
