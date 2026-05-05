# claude-statusbar

A custom status line for [Claude Code](https://claude.ai/code) inspired by the robbyrussell Oh My Zsh theme.

## Preview

```
➜  my-project git:(main) ✗ ↑2  │  Sonnet 4.6 · $0.042 · ~12.3k cached · ↑4.2k ↓1.1k · 34%
```

## What it shows

**Left side**
- Current directory (basename, `~` for home)
- Git branch with dirty indicator (`✗`) and unpushed commits (`↑N`)

**Right side** (separated by `│`)
- Model name (e.g. `Sonnet 4.6`)
- Rate limit usage — `5h:42% · 7d:18%` (only shown when available)
- Session cost in USD
- Cache savings — tokens read from cache (e.g. `~12.3k cached`)
- Per-turn token usage — `↑input ↓output`
- Context window usage % — color-coded green/yellow/red

## Install

```bash
git clone https://github.com/alexroitman/claude-statusbar.git
cd claude-statusbar
bash install.sh
```

Then restart Claude Code.

## Manual setup

Copy `claude-statusbar` to somewhere in your `$PATH` (e.g. `~/.local/bin/`) and make it executable:

```bash
cp claude-statusbar ~/.local/bin/claude-statusbar
chmod +x ~/.local/bin/claude-statusbar
```

Add to `~/.claude/settings.json`:

```json
{
  "statusLine": {
    "type": "command",
    "command": "/Users/yourname/.local/bin/claude-statusbar",
    "padding": 0
  }
}
```

## Requirements

- `zsh`
- `jq`
- `git`

## Inspiration

- [bilinkis/status-line](https://github.com/bilinkis/status-line) — the original Node.js status line script for Claude Code
