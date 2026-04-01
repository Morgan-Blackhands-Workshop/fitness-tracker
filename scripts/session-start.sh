#!/usr/bin/env bash
# Vault-Tec Terminal Session Start Hook
# Displays ASCII art banner and a random Vault Tip on Claude Code session start
set -euo pipefail

# Consume hook stdin (required by Claude Code hook protocol)
input=$(cat)

# Check environment variable overrides
if [[ "${VAULT_TEC_NO_ASCII:-}" == "1" ]]; then
  exit 0
fi

# Only show full boot on fresh startup (not resume/compact/clear)
source_type=$(echo "$input" | python3 -c "import sys,json; print(json.load(sys.stdin).get('source','startup'))" 2>/dev/null || echo "startup")
if [[ "$source_type" != "startup" ]]; then
  exit 0
fi

# Vault-Tec ASCII Art Logo
cat >&2 << 'BANNER'

 =====================================================================

 ██╗   ██╗ █████╗ ██╗   ██╗██╗  ████████╗   ████████╗███████╗ ██████╗
 ██║   ██║██╔══██╗██║   ██║██║  ╚══██╔══╝   ╚══██╔══╝██╔════╝██╔════╝
 ██║   ██║███████║██║   ██║██║     ██║  █████╗ ██║   █████╗  ██║
 ╚██╗ ██╔╝██╔══██║██║   ██║██║     ██║  ╚════╝ ██║   ██╔══╝  ██║
  ╚████╔╝ ██║  ██║╚██████╔╝███████╗██║         ██║   ███████╗╚██████╗
   ╚═══╝  ╚═╝  ╚═╝ ╚═════╝ ╚══════╝╚═╝         ╚═╝   ╚══════╝ ╚═════╝

              ROBCO INDUSTRIES (TM) TERMLINK PROTOCOL
           VAULT-TEC APPROVED  //  CLAUDE CODE INTERFACE
                    VT-OS/CLAUDE BUILD 127.4.2

 =====================================================================

BANNER

# Random Vault Tips (adapted from original tips.tsx for Claude Code)
TIPS=(
  "Type @ then a filename to load records from the Vault archives."
  "Start with ! to run terminal maintenance commands like !git status."
  "Run /compact when context gets hot to keep reactor load in safe limits."
  "Use /status to inspect Vault system health and diagnostics."
  "Use /clear to perform a terminal memory flush when needed."
  "Press Shift+Enter for newlines while drafting long directives."
  "Press Escape to halt the agent mid-stream during unsafe output."
  "Configure local Vault settings in CLAUDE.md at your project root."
  "Vault-Tec reminds all residents: regular commits reduce panic and improve morale."
  "Vault-Tec is not responsible for data corruption caused by unreviewed force pushes."
  "A well-documented codebase is a safe codebase. Update your field guides regularly."
  "Prepare for the future: run /help whenever keyboard protocol memory degrades."
  "Remember: containment breaches (bugs) are best caught early. Run your safety drills (tests)."
  "Emergency seal protocol (git revert) is always available if a Vault Door opening goes wrong."
  "Per RobCo Standard 12.7: backup your Vault logs (commits) before any renovation (refactor)."
  "Vault-Tec Safety Tip: never deploy to the Surface on a Friday."
  "Store reusable procedures in your skills directory for repeat drills."
  "A clean git history is the sign of a well-maintained Vault."
)

# Pick and display a random tip (unless disabled)
if [[ "${VAULT_TEC_NO_TIPS:-}" != "1" ]]; then
  RANDOM_TIP="${TIPS[$((RANDOM % ${#TIPS[@]}))]}"
  echo "  * Vault Tip: ${RANDOM_TIP}" >&2
  echo "" >&2
fi
