#!/bin/bash
SKILL_DIR="$HOME/.claude/skills/ux-for-devs"
mkdir -p "$SKILL_DIR"
cp "$(dirname "$0")/skill/SKILL.md" "$SKILL_DIR/SKILL.md"
echo "✓ ux-for-devs installed"
echo "  Open any project in Claude Code and say: /ux-for-devs"
