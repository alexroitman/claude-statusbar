#!/usr/bin/env bash
# Installs claude-statusbar to ~/.local/bin and configures Claude Code

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
INSTALL_PATH="$HOME/.local/bin/claude-statusbar"
SETTINGS_PATH="$HOME/.claude/settings.json"

mkdir -p "$HOME/.local/bin"

cp "$SCRIPT_DIR/claude-statusbar" "$INSTALL_PATH"
chmod +x "$INSTALL_PATH"
echo "✓ Installed to $INSTALL_PATH"

if [[ -f "$SETTINGS_PATH" ]]; then
  # Add statusLine config if not already present
  if ! jq -e '.statusLine' "$SETTINGS_PATH" > /dev/null 2>&1; then
    tmp=$(mktemp)
    jq '. + {statusLine: {type: "command", command: "'"$INSTALL_PATH"'", padding: 0}}' \
      "$SETTINGS_PATH" > "$tmp" && mv "$tmp" "$SETTINGS_PATH"
    echo "✓ Added statusLine config to $SETTINGS_PATH"
  else
    echo "✓ statusLine already configured in $SETTINGS_PATH"
  fi
else
  mkdir -p "$HOME/.claude"
  echo '{
  "statusLine": {
    "type": "command",
    "command": "'"$INSTALL_PATH"'",
    "padding": 0
  }
}' > "$SETTINGS_PATH"
  echo "✓ Created $SETTINGS_PATH"
fi

echo ""
echo "Done. Restart Claude Code to see the status line."
