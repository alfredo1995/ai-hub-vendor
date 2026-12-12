#!/bin/bash
# Sincroniza todos os mirrors com upstream
# Uso: ./sync-mirrors.sh [component]  (vazio = todos)

set -euo pipefail

MIRRORS=(
  "ai-hub-mirror-llama-cpp:https://github.com/ggml-org/llama.cpp"
  "ai-hub-mirror-ggml:https://github.com/ggml-org/ggml"
  "ai-hub-mirror-candle:https://github.com/huggingface/candle"
  "ai-hub-mirror-tokenizers:https://github.com/huggingface/tokenizers"
  "ai-hub-mirror-onnxruntime:https://github.com/microsoft/onnxruntime"
  "ai-hub-mirror-mlc-llm:https://github.com/mlc-ai/mlc-llm"
  "ai-hub-mirror-wasmedge:https://github.com/WasmEdge/WasmEdge"
)

sync_one() {
  local repo=$1
  local upstream=$2
  echo "=== Sincronizando $repo ==="
  cd /tmp
  rm -rf "$repo"
  git clone --mirror "$upstream" "$repo"
  cd "$repo"
  git push --mirror "https://github.com/alfredo1995/$repo.git"
  echo "✅ $repo sincronizado"
}

for mirror in "${MIRRORS[@]}"; do
  IFS=':' read -r repo upstream <<< "$mirror"
  if [[ -z "${1:-}" || "$1" == "$repo" ]]; then
    sync_one "$repo" "$upstream"
  fi
done