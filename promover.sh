#!/usr/bin/env bash
# Promove para o painel de demonstração da TV da CTC a versão JÁ VALIDADA na bancada
# (atlas-tv-maquete2). Só depois do OK do Anderson na TV.
# Uso: bash promover.sh [pasta-da-bancada=/c/Workspace/atlas-tv-maquete2] ["mensagem"]
set -euo pipefail
BANCADA="${1:-/c/Workspace/atlas-tv-maquete2}"
MSG="${2:-promove a bancada @$(git -C "$BANCADA" rev-parse --short HEAD)}"
AQUI="$(cd "$(dirname "$0")" && pwd)"
rm -rf "$AQUI/painel-tv"
cp -r "$BANCADA/painel-tv" "$BANCADA/brand" "$BANCADA/logos" "$BANCADA/simulador.js" "$AQUI/"
V=$(date +%s)
sed -i -E "s#\?v=[0-9a-z]+#?v=$V#g" "$AQUI/index.html"
cd "$AQUI"
git add -A
git commit -q -m "$MSG" || { echo "nada mudou"; exit 0; }
git -c credential.helper= -c 'credential.helper=!gh auth git-credential' push -q origin main
echo "publicado: $MSG — https://ctc-tech.github.io/atlas-tv/ (~1 min)"
