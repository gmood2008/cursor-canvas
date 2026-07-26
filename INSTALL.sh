#!/usr/bin/env bash
set -euo pipefail
SRC="$(cd "$(dirname "$0")" && pwd)"
DEST="${HOME}/.cursor/skills/cursor-canvas"
mkdir -p "${HOME}/.cursor/skills"
ln -sfn "$SRC" "$DEST"
echo "OK: $DEST -> $SRC"
echo "Next: open Cursor → Customize → Skills, then type /cursor-canvas in Agent chat."
