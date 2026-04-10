#!/bin/bash
# maoxuanwisdom installer for Claude Code
# Usage: git clone https://github.com/duxj4520/maoxuanwisdom.git && cd maoxuanwisdom && bash install.sh

set -e

SKILL_DIR="$HOME/.claude/skills/mao-distill"

if [ -d "$SKILL_DIR" ]; then
  echo "Warning: $SKILL_DIR already exists. Backing up to ${SKILL_DIR}.bak"
  mv "$SKILL_DIR" "${SKILL_DIR}.bak"
fi

mkdir -p "$HOME/.claude/skills"
cp -r "$(dirname "$0")" "$SKILL_DIR"

# Remove git and install artifacts from the skill directory
rm -rf "$SKILL_DIR/.git" "$SKILL_DIR/install.sh" "$SKILL_DIR/LICENSE" "$SKILL_DIR/README.md" "$SKILL_DIR/.gitignore"

echo ""
echo "Installed to $SKILL_DIR"
echo ""
echo "Next step: get the source texts for full-text fallback search:"
echo "  git clone https://github.com/NpTime/MaoZeDongAnthology.git ~/MaoZeDongAnthology"
echo ""
echo "Then open Claude Code and try:"
echo '  "我们团队最近士气很低，毛选怎么看？"'
echo ""
