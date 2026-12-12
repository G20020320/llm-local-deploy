#!/usr/bin/env bash
# 按框架启动本地推理服务
# 用法: bash scripts/serve.sh <模型路径> [vllm|sglang|llama|ollama] [端口] [TP卡数]
# 示例: bash scripts/serve.sh ~/models/Qwen4-35B-A3B vllm 8000 1
set -euo pipefail

MODEL_PATH="${1:?用法: serve.sh <模型路径> [vllm|sglang|llama|ollama] [端口] [TP卡数]}"
FRAMEWORK="${2:-vllm}"
PORT="${3:-8000}"
TP="${4:-1}"

MODEL_NAME="$(basename "$MODEL_PATH")"

case "$FRAMEWORK" in
  vllm)
    exec vllm serve "$MODEL_PATH" \
      --served-model-name "$MODEL_NAME" \
      --tensor-parallel-size "$TP" \
      --max-model-len 32768 \
      --port "$PORT"
    ;;
  sglang)
    exec python -m sglang.launch_server \
      --model-path "$MODEL_PATH" \
      --tp "$TP" \
      --context-length 32768 \
      --host 0.0.0.0 --port "$PORT"
    ;;
  llama)
    GGUF="$(ls "$MODEL_PATH"/*.gguf 2>/dev/null | head -1)"
    if [ -z "$GGUF" ]; then
      echo "目录里没有 .gguf 文件: $MODEL_PATH" >&2
      exit 1
    fi
    exec ./build/bin/llama-server -m "$GGUF" -c 32768 -ngl 99 --host 0.0.0.0 --port "$PORT"
    ;;
  ollama)
    exec ollama run "$MODEL_NAME"
    ;;
  *)
    echo "不支持的框架: $FRAMEWORK（可选 vllm / sglang / llama / ollama）" >&2
    exit 1
    ;;
esac
