#!/usr/bin/env sh
# caveman-compact installer (macOS / Linux).
# Installs the skill for BOTH Claude and Codex, wherever each is set up:
#   Claude Code : ~/.claude/skills/caveman-compact/SKILL.md   (skill)
#   Codex       : ~/.codex/prompts/caveman-compact.md         (/caveman-compact prompt)
#
# Run locally from a clone:   sh install.sh
# One-liner (remote):
#   curl -fsSL https://raw.githubusercontent.com/asidko/caveman-compact/main/install.sh | sh
set -eu

RAW="https://raw.githubusercontent.com/asidko/caveman-compact/main"

# Resolve the skill body: local clone first, else download.
SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd 2>/dev/null || echo ".")
SKILL_REL="skills/caveman-compact/SKILL.md"
TMP=$(mktemp)
if [ -f "$SCRIPT_DIR/$SKILL_REL" ]; then
  cp "$SCRIPT_DIR/$SKILL_REL" "$TMP"
else
  curl -fsSL "$RAW/$SKILL_REL" -o "$TMP"
fi

installed=0

# --- Claude Code ---
CLAUDE_DIR="${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}/caveman-compact"
mkdir -p "$CLAUDE_DIR"
cp "$TMP" "$CLAUDE_DIR/SKILL.md"
echo "✅ Claude: $CLAUDE_DIR/SKILL.md"
installed=1

# --- Codex ---
CODEX_HOME="${CODEX_HOME:-$HOME/.codex}"
CODEX_PROMPTS="$CODEX_HOME/prompts"
mkdir -p "$CODEX_PROMPTS"
cp "$TMP" "$CODEX_PROMPTS/caveman-compact.md"
echo "✅ Codex:  $CODEX_PROMPTS/caveman-compact.md"

rm -f "$TMP"
[ "$installed" = 1 ] && echo "Use it with:  /caveman-compact <text or filepath>"
