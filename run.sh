#!/bin/bash
set -e
DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$DIR"

if [ ! -d ".venv" ]; then
  echo "Ambiente não encontrado. Rode ./setup.sh primeiro."
  exit 1
fi

source .venv/bin/activate

PORT="${PORT:-8680}"
ADDR="${ADDR:-127.0.0.1}"
CFG="$DIR/mkdocs.yml"

# Permite apontar para outra pasta sem editar mkdocs.yml
if [ -n "$DOCS_DIR" ]; then
  TMP="$DIR/.mkdocs.local.yml"
  sed "s|^docs_dir: .*|docs_dir: ${DOCS_DIR}|" "$CFG" > "$TMP"
  CFG="$TMP"
  echo "[i] Usando DOCS_DIR=$DOCS_DIR"
fi

echo "[i] Servindo em http://$ADDR:$PORT"
mkdocs serve -a "$ADDR:$PORT" -f "$CFG"
