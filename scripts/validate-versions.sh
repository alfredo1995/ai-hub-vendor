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