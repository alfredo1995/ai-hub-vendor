#!/bin/bash
# Restaura repositórios a partir de bundles/git archives

set -euo pipefail

restore_repo() {
  local repo=$1
  local bundle_path=$2
  echo "Restaurando $repo de $bundle_path..."
  git clone "$bundle_path" "$repo"
  echo "✅ $repo restaurado"
}

# Exemplo de uso:
# restore_repo "ai-hub-mirror-llama-cpp" "/backups/llama-cpp.bundle"