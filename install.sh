#!/bin/bash
# Install the tailserve skill for Claude Code

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SKILL_NAME="tailserve"
OLD_SKILL_NAME="tailscale-preview"

echo "Installing $SKILL_NAME skill for Claude Code..."

# Remove old tailscale-preview skill if it exists
if [ -L "$HOME/.claude/skills/$OLD_SKILL_NAME" ] || [ -d "$HOME/.claude/skills/$OLD_SKILL_NAME" ]; then
    rm -f "$HOME/.claude/skills/$OLD_SKILL_NAME"
    echo "  Removed old ~/.claude/skills/$OLD_SKILL_NAME symlink"
fi

if [ -d "$HOME/.agents/skills/$OLD_SKILL_NAME" ]; then
    rm -rf "$HOME/.agents/skills/$OLD_SKILL_NAME"
    echo "  Removed old ~/.agents/skills/$OLD_SKILL_NAME directory"
fi

# Create ~/.agents/skills/tailserve -> this repo
mkdir -p "$HOME/.agents/skills"
if [ -L "$HOME/.agents/skills/$SKILL_NAME" ]; then
    rm "$HOME/.agents/skills/$SKILL_NAME"
fi
ln -s "$SCRIPT_DIR" "$HOME/.agents/skills/$SKILL_NAME"
echo "  ~/.agents/skills/$SKILL_NAME -> $SCRIPT_DIR"

# Create ~/.claude/skills/tailserve -> relative path to ~/.agents/skills/tailserve
mkdir -p "$HOME/.claude/skills"
if [ -L "$HOME/.claude/skills/$SKILL_NAME" ]; then
    rm "$HOME/.claude/skills/$SKILL_NAME"
fi
ln -s "../../.agents/skills/$SKILL_NAME" "$HOME/.claude/skills/$SKILL_NAME"
echo "  ~/.claude/skills/$SKILL_NAME -> ../../.agents/skills/$SKILL_NAME"

echo "Done! The $SKILL_NAME skill is now available in Claude Code."
