#!/usr/bin/env bash
set -euo pipefail

TARGET_DIR="${1:-.}"
mkdir -p "$TARGET_DIR/docs/design/references"

if [ ! -f "$TARGET_DIR/CLAUDE.md" ]; then
  cp "$HOME/meu-web-studio-kit/templates/PROJECT-CLAUDE.md" "$TARGET_DIR/CLAUDE.md"
  echo "✅ CLAUDE.md enxuto criado em $TARGET_DIR/CLAUDE.md (conectado ao Web Studio Kit)"
else
  echo "ℹ️  $TARGET_DIR/CLAUDE.md já existe (mantido intacto)."
fi

if [ ! -f "$TARGET_DIR/.env.example" ]; then
  echo "PUBLIC_API_URL=https://api.exemplo.com/prod" > "$TARGET_DIR/.env.example"
  echo "✅ .env.example criado."
fi

echo "✅ Pasta docs/design/references pronta."
