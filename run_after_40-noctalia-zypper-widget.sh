#!/usr/bin/env bash
set -euo pipefail

WIDGET_DIR="$HOME/.local/share/noctalia-plugins/zypper-widget"

command -v noctalia >/dev/null || exit 0
[ -x "$WIDGET_DIR/install.sh" ] || exit 0

if ! noctalia msg plugins list >/dev/null 2>&1; then
  echo ">>> noctalia not running; skipping zypper widget (re-run 'chezmoi apply' after login)"
  exit 0
fi

if noctalia msg plugins list | grep -q '^nate/zypper-updates .* enabled'; then
  exit 0
fi

echo ">>> Noctalia zypper widget"
"$WIDGET_DIR/install.sh" tray
