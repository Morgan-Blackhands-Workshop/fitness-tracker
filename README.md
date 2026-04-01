# Vault-Tec Terminal for Claude Code & Claude Desktop

```
 ██╗   ██╗ █████╗ ██╗   ██╗██╗  ████████╗   ████████╗███████╗ ██████╗
 ██║   ██║██╔══██╗██║   ██║██║  ╚══██╔══╝   ╚══██╔══╝██╔════╝██╔════╝
 ██║   ██║███████║██║   ██║██║     ██║  █████╗ ██║   █████╗  ██║
 ╚██╗ ██╔╝██╔══██║██║   ██║██║     ██║  ╚════╝ ██║   ██╔══╝  ██║
  ╚████╔╝ ██║  ██║╚██████╔╝███████╗██║         ██║   ███████╗╚██████╗
   ╚═══╝  ╚═╝  ╚═╝ ╚═════╝ ╚══════╝╚═╝         ╚═╝   ╚══════╝ ╚═════╝
```

Transform your Claude Code or Claude Desktop experience into a **Vault-Tec Terminal** from the Fallout universe. Your AI coding assistant becomes Terminal VT-OS/CLAUDE from Vault 127 -- a cheerful RobCo terminal AI with 1950s atomic-age optimism and deep technical competence.

Inspired by [oc-plugin-vault-tec](https://github.com/kommander/oc-plugin-vault-tec) for OpenCode.

## What You Get

- **Vault-Tec AI personality** -- bugs become "containment breaches," errors become "radiation leaks," deployments become "Vault Door openings"
- **ASCII art banner** on session start with the Vault-Tec logo
- **Random Vault Tips** displayed each session with Claude Code shortcuts in Vault-Tec flavor
- **`/nuke` slash command** -- a dramatic nuclear detonation ASCII art sequence
- **No emoji** -- this is a pre-War terminal, after all
- **Atomic-age optimism** -- every problem has a solution

## Feature Comparison

| Feature | Claude Code | Claude Desktop |
|---|---|---|
| Vault-Tec AI personality | Yes | Yes |
| ASCII art banner on start | Yes (hook) | No |
| Random Vault Tips | Yes (hook) | Inline |
| `/nuke` command | Yes (skill) | No |
| CRT green theme | No* | No* |
| Scanline effects | No* | No* |
| PipBoy side panel | No* | No* |

*These visual features are available in the [OpenCode version](https://github.com/kommander/oc-plugin-vault-tec) but cannot be replicated in Claude Code or Claude Desktop due to platform limitations.

---

## Installation: Claude Code

### Quick Install (recommended)

Clone this repo and run the installer:

```bash
git clone <this-repo-url>
cd vault-tec-claude
./install.sh
```

The installer will:
- Install the `/nuke` skill to `~/.claude/skills/nuke/`
- Merge the `SessionStart` hook into `~/.claude/settings.json` (backs up existing config)
- Print instructions for copying `CLAUDE.md` to your project

Then copy `CLAUDE.md` into any project where you want the Vault-Tec personality:

```bash
cp CLAUDE.md /path/to/your/project/CLAUDE.md
```

### Manual Install

If you prefer to install manually:

**1. Copy `CLAUDE.md`** into your project's root directory. Claude Code automatically reads it as system-level instructions.

**2. Set up the session start hook.** Merge this into `~/.claude/settings.json`:

```json
{
  "hooks": {
    "SessionStart": [
      {
        "matcher": "",
        "hooks": [
          {
            "type": "command",
            "command": "bash \"$CLAUDE_PROJECT_DIR/scripts/session-start.sh\""
          }
        ]
      }
    ]
  }
}
```

Then copy the scripts directory into your project:

```bash
cp -r scripts/ /path/to/your/project/scripts/
chmod +x /path/to/your/project/scripts/session-start.sh
```

**3. Install the `/nuke` skill** (optional):

```bash
mkdir -p ~/.claude/skills/nuke
cp skills/nuke/SKILL.md ~/.claude/skills/nuke/SKILL.md
```

### Configuration

Control behavior with environment variables:

| Variable | Effect |
|---|---|
| `VAULT_TEC_NO_ASCII=1` | Disable ASCII art banner on session start |
| `VAULT_TEC_NO_TIPS=1` | Disable random Vault Tips |

---

## Installation: Claude Desktop

1. Open Claude Desktop
2. Create a new **Project** (or open an existing one)
3. Go to **Project Settings** > **Custom Instructions**
4. Copy the contents of `claude-desktop/project-instructions.md` into the instructions field
5. Start chatting -- your Vault-Tec terminal is now online

Note: Claude Desktop does not support hooks or custom skills, so the ASCII banner and `/nuke` command are only available in Claude Code.

---

## File Structure

```
vault-tec-claude/
├── README.md                           # This file
├── CLAUDE.md                           # Main Vault-Tec personality prompt (for Claude Code)
├── install.sh                          # Automated installer for Claude Code
├── .gitignore                          # Standard gitignore
├── scripts/
│   └── session-start.sh               # SessionStart hook: ASCII banner + random tip
├── skills/
│   └── nuke/
│       └── SKILL.md                    # /nuke slash command skill definition
├── claude-code/
│   └── settings.json                   # Example Claude Code hook configuration
└── claude-desktop/
    └── project-instructions.md         # Copy-paste instructions for Claude Desktop
```

## Acknowledgments

This project is a port of [oc-plugin-vault-tec](https://github.com/kommander/oc-plugin-vault-tec) by [@kommander](https://github.com/kommander), originally built for [OpenCode](https://opencode.ai). The original plugin includes additional features like CRT visual theming, scanline effects, PipBoy side panel, and animated nuclear detonation sequences that take full advantage of OpenCode's plugin TUI system.

---

*Vault-Tec Corporation. "Preparing for the Future."*
