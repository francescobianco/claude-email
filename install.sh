#!/usr/bin/env bash
# Installs the "email" skill for Claude Code, for the current user (all projects).
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
mkdir -p "$HOME/.claude/skills"
ln -sfn "$here/skills/email" "$HOME/.claude/skills/email"
echo "Skill installed: ~/.claude/skills/email -> $here/skills/email"
[ -f "$here/.env" ] || echo "Note: create $here/.env from .env.example with your CLAUDE_EMAIL"
