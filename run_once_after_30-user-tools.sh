#!/usr/bin/env bash
set -euo pipefail
mkdir -p "$HOME/.local/bin"

echo ">>> fnm + Node"
if [ ! -x "$HOME/.local/share/fnm/fnm" ]; then
  curl -fsSL https://fnm.vercel.app/install | bash -s -- --skip-shell
fi
export PATH="$HOME/.local/share/fnm:$PATH"
eval "$(fnm env --shell bash)"
fnm install --lts && fnm default lts-latest || true

echo ">>> Claude Code"
command -v claude >/dev/null || curl -fsSL https://claude.ai/install.sh | bash

echo ">>> Ollama"
if ! command -v ollama >/dev/null; then
  curl -fsSL https://ollama.com/install.sh | sh
  sudo usermod -aG ollama "$USER" || true
fi

echo ">>> Go tools"
command -v go >/dev/null && go install github.com/sqlc-dev/sqlc/cmd/sqlc@latest || true

echo ">>> Azure CLI (venv)"
if [ ! -x "$HOME/.local/share/azure-cli-venv/bin/az" ]; then
  python3 -m venv "$HOME/.local/share/azure-cli-venv"
  "$HOME/.local/share/azure-cli-venv/bin/pip" install -q azure-cli
  ln -sf "$HOME/.local/share/azure-cli-venv/bin/az" "$HOME/.local/bin/az"
fi

echo ">>> JetBrains Toolbox"
TOOLBOX_DIR="$HOME/.local/opt/jetbrains-toolbox"
if [ ! -x "$TOOLBOX_DIR/bin/jetbrains-toolbox" ]; then
  mkdir -p "$TOOLBOX_DIR"
  curl -fsSL "https://data.services.jetbrains.com/products/download?platform=linux&code=TBA" \
    | tar -xz -C "$TOOLBOX_DIR" --strip-components=1
  ln -sf "$TOOLBOX_DIR/bin/jetbrains-toolbox" "$HOME/.local/bin/jetbrains-toolbox"
fi
