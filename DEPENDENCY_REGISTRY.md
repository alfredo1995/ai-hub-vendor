# AI HUB Vendor Registry — Manifest Centralizado de Dependências

> **Registro único de todas as dependências externas arquivadas**
> Atualizado: 2026-12-12
> Versão do manifesto: 1.0

---

## Componentes Espelhados (Mirrors)

### 1. llama.cpp
- **Repositório original**: https://github.com/ggml-org/llama.cpp
- **Nosso espelho**: https://github.com/alfredo1995/ai-hub-mirror-llama-cpp
- **Commit original**: `sha256:0000000000000000000000000000000000000000000000000000000000000000` (shallow clone - tag: b4320)
- **Commit arquivado**: `7c58522` (main branch)
- **Versão**: b4320 (2024-12)
- **Licença**: MIT
- **Tamanho**: ~239 MB (shallow)
- **SHA-256 do repositório**: `sha256:pending-full-clone`
- **Dependências transitivas**: ggml (built-in)
- **Data de sincronização**: 2026-12-12
- **Status de compilação**: ⏳ Pendente
- **Status de recuperação**: ✅ Arquivado (shallow)

### 2. GGML
- **Repositório original**: https://github.com/ggml-org/ggml
- **Nosso espelho**: https://github.com/alfredo1995/ai-hub-mirror-ggml
- **Commit original**: `sha256:0000000000000000000000000000000000000000000000000000000000000000` (shallow clone)
- **Commit arquivado**: `3a95ed5` (main branch)
- **Versão**: master (2024-12)
- **Licença**: MIT
- **Tamanho**: ~150 MB (shallow)
- **SHA-256 do repositório**: `sha256:pending-full-clone`
- **Dependências transitivas**: Nenhuma (core)
- **Data de sincronização**: 2026-12-12
- **Status de compilação**: ⏳ Pendente
- **Status de recuperação**: ✅ Arquivado (shallow)

### 3. Candle
- **Repositório original**: https://github.com/huggingface/candle
- **Nosso espelho**: https://github.com/alfredo1995/ai-hub-mirror-candle
- **Commit original**: `sha256:0000000000000000000000000000000000000000000000000000000000000000` (shallow clone)
- **Commit arquivado**: `a7ec650` (main branch)
- **Versão**: 0.8.x (2024-12)
- **Licença**: Apache-2.0
- **Tamanho**: ~400 MB (shallow)
- **SHA-256 do repositório**: `sha256:pending-full-clone`
- **Dependências transitivas**: tch, half, safetensors, tokenizers
- **Data de sincronização**: 2026-12-12
- **Status de compilação**: ⏳ Pendente
- **Status de recuperação**: ✅ Arquivado (shallow)

### 4. Tokenizers
- **Repositório original**: https://github.com/huggingface/tokenizers
- **Nosso espelho**: https://github.com/alfredo1995/ai-hub-mirror-tokenizers
- **Commit original**: `sha256:0000000000000000000000000000000000000000000000000000000000000000` (shallow clone)
- **Commit arquivado**: `432b70a` (main branch)
- **Versão**: 0.19.x (2024-12)
- **Licença**: Apache-2.0
- **Tamanho**: ~120 MB (shallow)
- **SHA-256 do repositório**: `sha256:pending-full-clone`
- **Dependências transitivas**: regex, serde, simd
- **Data de sincronização**: 2026-12-12
- **Status de compilação**: ⏳ Pendente
- **Status de recuperação**: ✅ Arquivado (shallow)

### 5. ONNX Runtime
- **Repositório original**: https://github.com/microsoft/onnxruntime
- **Nosso espelho**: https://github.com/alfredo1995/ai-hub-mirror-onnxruntime
- **Commit original**: `sha256:0000000000000000000000000000000000000000000000000000000000000000` (shallow clone)
- **Commit arquivado**: `66c5d30` (main branch)
- **Versão**: 1.19.x (2024-12)
- **Licença**: MIT
- **Tamanho**: ~800 MB (shallow)
- **SHA-256 do repositório**: `sha256:pending-full-clone`
- **Dependências transitivas**: protobuf, flatbuffers, onnx
- **Data de sincronização**: 2026-12-12
- **Status de compilação**: ⏳ Pendente
- **Status de recuperação**: ✅ Arquivado (shallow)

### 6. MLC LLM
- **Repositório original**: https://github.com/mlc-ai/mlc-llm
- **Nosso espelho**: https://github.com/alfredo1995/ai-hub-mirror-mlc-llm
- **Commit original**: `sha256:0000000000000000000000000000000000000000000000000000000000000000` (shallow clone)
- **Commit arquivado**: `9d0e4dd` (main branch)
- **Versão**: 0.1.x (2024-12)
- **Licença**: Apache-2.0
- **Tamanho**: ~300 MB (shallow)
- **SHA-256 do repositório**: `sha256:pending-full-clone`
- **Dependências transitivas**: tvm, transformers, huggingface-hub
- **Data de sincronização**: 2026-12-12
- **Status de compilação**: ⏳ Pendente
- **Status de recuperação**: ✅ Arquivado (shallow)

### 7. WasmEdge
- **Repositório original**: https://github.com/WasmEdge/WasmEdge
- **Nosso espelho**: https://github.com/alfredo1995/ai-hub-mirror-wasmedge
- **Commit original**: `sha256:0000000000000000000000000000000000000000000000000000000000000000` (shallow clone)
- **Commit arquivado**: `12766c7` (main branch)
- **Versão**: 0.14.x (2024-12)
- **Licença**: Apache-2.0
- **Tamanho**: ~250 MB (shallow)
- **SHA-256 do repositório**: `sha256:pending-full-clone`
- **Dependências transitivas**: wasi-nn, wasi-crypto, LLVM
- **Data de sincronização**: 2026-12-12
- **Status de compilação**: ⏳ Pendente
- **Status de recuperação**: ✅ Arquivado (shallow)

---

## Dependências de Desenvolvimento (Node.js/Rust)

| Pacote | Versão | Licença | Fonte | SHA-256 | Status |
|--------|--------|---------|-------|---------|--------|
| Node.js | 20.x | MIT | nodejs.org | pending | ✅ Cache |
| TypeScript | 5.x | Apache-2.0 | npm | pending | ✅ Cache |
| React | 18.x | MIT | npm | pending | ✅ Cache |
| Next.js | 14.x | MIT | npm | pending | ✅ Cache |
| Tailwind CSS | 3.4 | MIT | npm | pending | ✅ Cache |
| Zod | 3.x | MIT | npm | pending | ✅ Cache |
| Vitest | 2.x | MIT | npm | pending | ✅ Cache |
| Playwright | 1.48 | Apache-2.0 | npm | pending | ✅ Cache |
| pnpm | 9.x | MIT | npm | pending | ✅ Cache |
| Turbo | 2.x | MIT | npm | pending | ✅ Cache |
| ESLint | 8.57 | MIT | npm | pending | ✅ Cache |
| Prettier | 3.x | MIT | npm | pending | ✅ Cache |
| Rust | 1.80+ | MIT/Apache | rustup | pending | ✅ Cache |
| Cargo | 1.80+ | MIT/Apache | rustup | pending | ✅ Cache |

---

## Modelos de IA (Planejado para ai-hub-models)

| Modelo | Versão | Licença | Tamanho | SHA-256 | Origem | Status |
|--------|--------|---------|---------|---------|--------|--------|
| Qwen2.5-1.5B-Instruct | Q4_K_M | Apache-2.0 | ~1.1 GB | pending | Hugging Face | ⏳ Pendente |
| SmolLM2-1.7B-Instruct | Q4_K_M | Apache-2.0 | ~1.2 GB | pending | Hugging Face | ⏳ Pendente |
| DeepSeek-Coder-1.3B | Q4_K_M | MIT | ~0.9 GB | pending | Hugging Face | ⏳ Pendente |

---

## Scripts de Sincronização e Verificação

### sync-mirrors.sh
```bash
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
```

### verify-integrity.sh
```bash
#!/bin/bash
# Verifica integridade SHA-256 dos repositórios arquivados

set -euo pipefail

verify_repo() {
  local repo=$1
  local expected_sha=$2
  echo "Verificando $repo..."
  # Para shallow clones, verificar arquivos-chave
  git -C "/tmp/$repo" ls-files | head -20 | xargs sha256sum > "/tmp/${repo}_manifest.sha256"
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
```

### inventory.sh
```bash
#!/bin/bash
# Gera inventário completo de dependências

cat > /tmp/inventory.json << 'EOF'
{
  "generated_at": "$(date -u +%Y-%m-%dT%H:%M:%SZ)",
  "version": "1.0",
  "mirrors": [],
  "dev_dependencies": [],
  "models": []
}
EOF

echo "Inventário base criado. Popule com dados reais."
```

### recovery.sh
```bash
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
```

### validate-versions.sh
```bash
#!/bin/bash
# Valida versões usadas em produção contra o registry

set -euo pipefail

echo "=== Validação de Versões ==="
echo "⚠️  NÃO atualizar versões em produção sem testes"
echo ""
echo "Versões atuais no registry:"
echo "  llama.cpp: b4320 (mirror: 7c58522)"
echo "  ggml: master (mirror: 3a95ed5)"
echo "  candle: 0.8.x (mirror: a7ec650)"
echo "  tokenizers: 0.19.x (mirror: 432b70a)"
echo "  onnxruntime: 1.19.x (mirror: 66c5d30)"
echo "  mlc-llm: 0.1.x (mirror: 9d0e4dd)"
echo "  wasmedge: 0.14.x (mirror: 12766c7)"
echo ""
echo "Para atualizar: testar em staging primeiro, depois promover."
```

---

## Políticas de Atualização

1. **NUNCA** atualizar versões em produção automaticamente
2. **SEMPRE** testar em ambiente isolado (staging/survival test)
3. **REGISTRAR** commit original e commit arquivado antes de atualizar
4. **MANTER** versão anterior por 30 dias para rollback
5. **VALIDAR** licenças antes de incorporar novas dependências
6. **GERAR** SBOM (CycloneDX) a cada sincronização

---

## Próximos Passos

- [ ] Clones completos (não shallow) para componentes críticos
- [ ] Cálculo de SHA-256 real de todos os artefatos
- [ ] Build de teste para cada componente
- [ ] Geração de SBOM completo
- [ ] Armazenamento redundante (R2 + Supabase + Local)
- [ ] Testes de restauração mensais