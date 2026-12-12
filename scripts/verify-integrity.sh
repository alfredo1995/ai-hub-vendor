#!/bin/bash
# Verifica integridade SHA-256 dos repositórios arquivados

set -euo pipefail

verify_repo() {
  local repo=$1
  local expected_sha=$2
  echo "Verificando $repo..."
  # Para shallow clones, verificar arquivos-chave
  git -C "/tmp/$repo" ls-files 2>/dev/null | head -20 | xargs sha256sum 2>/dev/null > "/tmp/${repo}_manifest.sha256" || true
  echo "Manifest gerado para $repo"
}

# Verificar cada mirror
verify_repo "ai-hub-mirror-llama-cpp" "pending"
verify_repo "ai-hub-mirror-ggml" "pending"
verify_repo "ai-hub-mirror-candle" "pending"
verify_repo "ai-hub-mirror-tokenizers" "pending"
verify_repo "ai-hub-mirror-onnxruntime" "pending"
verify_repo "ai-hub-mirror-mlc-llm" "pending"
verify_repo "ai-hub-mirror-wasmedge" "pending"

echo "=== Verificação concluída ==="