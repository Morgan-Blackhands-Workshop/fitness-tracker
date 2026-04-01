#!/usr/bin/env bash
# Vault-Tec Terminal Installer for Claude Code
# Installs personality prompt, hooks, and skills
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLAUDE_SETTINGS_DIR="$HOME/.claude"
CLAUDE_SETTINGS="$CLAUDE_SETTINGS_DIR/settings.json"
SKILL_DIR="$CLAUDE_SETTINGS_DIR/skills/nuke"

echo ""
echo "  ====================================================="
echo "  VAULT-TEC INDUSTRIES -- INSTALLATION PROTOCOL"
echo "  VT-OS/CLAUDE TERMINAL INTEGRATION"
echo "  ====================================================="
echo ""

# --- Step 1: Check for jq ---
if ! command -v jq &>/dev/null; then
  echo "  [WARNING] jq is not installed."
  echo "  jq is needed to safely merge hook config into settings.json."
  echo "  Install it with: sudo apt install jq / brew install jq"
  echo ""
  echo "  You can still install manually by merging claude-code/settings.json"
  echo "  into ~/.claude/settings.json yourself."
  echo ""
  HAVE_JQ=false
else
  HAVE_JQ=true
fi

# --- Step 2: Install /nuke skill ---
echo "  > Installing /nuke skill..."
mkdir -p "$SKILL_DIR"
cp "$SCRIPT_DIR/skills/nuke/SKILL.md" "$SKILL_DIR/SKILL.md"
echo "  > /nuke skill installed to $SKILL_DIR"
echo ""

# --- Step 3: Merge hooks into settings.json ---
if [[ "$HAVE_JQ" == true ]]; then
  echo "  > Configuring SessionStart hook..."

  if [[ ! -f "$CLAUDE_SETTINGS" ]]; then
    echo "  > No settings.json found. Creating new one..."
    mkdir -p "$CLAUDE_SETTINGS_DIR"
    cp "$SCRIPT_DIR/claude-code/settings.json" "$CLAUDE_SETTINGS"
    echo "  > settings.json created at $CLAUDE_SETTINGS"
  else
    # Backup existing settings
    cp "$CLAUDE_SETTINGS" "$CLAUDE_SETTINGS.vault-tec-backup"
    echo "  > Backed up existing settings to $CLAUDE_SETTINGS.vault-tec-backup"

    # Check if SessionStart hook already exists
    EXISTING=$(jq '.hooks.SessionStart // []' "$CLAUDE_SETTINGS" 2>/dev/null || echo "[]")
    VAULT_TEC_HOOK=$(jq '.hooks.SessionStart[0]' "$SCRIPT_DIR/claude-code/settings.json")

    # Check if our hook is already there
    if echo "$EXISTING" | jq -e '.[].hooks[].command | test("session-start.sh")' &>/dev/null; then
      echo "  > SessionStart hook already configured. Skipping."
    else
      # Merge the hook in
      jq --argjson hook "$VAULT_TEC_HOOK" '.hooks.SessionStart = ((.hooks.SessionStart // []) + [$hook])' "$CLAUDE_SETTINGS" > "$CLAUDE_SETTINGS.tmp"
      mv "$CLAUDE_SETTINGS.tmp" "$CLAUDE_SETTINGS"
      echo "  > SessionStart hook added to settings.json"
    fi
  fi
  echo ""
fi

# --- Step 4: Instructions for CLAUDE.md ---
echo "  ====================================================="
echo "  INSTALLATION COMPLETE"
echo "  ====================================================="
echo ""
echo "  To activate the Vault-Tec personality in a project:"
echo ""
echo "    cp $SCRIPT_DIR/CLAUDE.md /path/to/your/project/CLAUDE.md"
echo ""
echo "  The SessionStart hook and /nuke skill are installed globally."
echo ""
echo "  Environment variables (optional):"
echo "    VAULT_TEC_NO_ASCII=1   Disable ASCII art banner"
echo "    VAULT_TEC_NO_TIPS=1    Disable random tips"
echo ""
echo "  For Claude Desktop, see: claude-desktop/project-instructions.md"
echo ""
echo "  Vault-Tec. Preparing for the future."
echo ""
