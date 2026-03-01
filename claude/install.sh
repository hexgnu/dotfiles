#!/bin/bash
# Sync Claude Code configuration from dotfiles to ~/.claude

set -e

DOTFILES_CLAUDE="$HOME/git/personal/dotfiles/claude"
CLAUDE_DIR="$HOME/.claude"

echo "Syncing Claude Code configuration from dotfiles..."
echo ""

# Create backup if ~/.claude exists
if [ -d "$CLAUDE_DIR" ]; then
    BACKUP_DIR="$CLAUDE_DIR.backup.$(date +%Y%m%d-%H%M%S)"
    echo "Creating backup: $BACKUP_DIR"
    cp -r "$CLAUDE_DIR" "$BACKUP_DIR"
    echo ""
fi

# Create directories if they don't exist
mkdir -p "$CLAUDE_DIR"/{agents,skills,commands}

# Sync config directories
# NOTE: Using --no-delete to preserve local-only agents
echo "Syncing agents (preserving local extras)..."
rsync -av "$DOTFILES_CLAUDE/agents/" "$CLAUDE_DIR/agents/"

echo "Syncing skills..."
rsync -av --delete "$DOTFILES_CLAUDE/skills/" "$CLAUDE_DIR/skills/"

echo "Syncing commands..."
rsync -av --delete "$DOTFILES_CLAUDE/commands/" "$CLAUDE_DIR/commands/"

# Copy settings if exists
if [ -f "$DOTFILES_CLAUDE/settings.json" ]; then
    echo "Copying settings..."
    cp "$DOTFILES_CLAUDE/settings.json" "$CLAUDE_DIR/settings.json"
fi

echo ""
echo "✓ Claude Code configuration synced"
echo ""
echo "  Synced from dotfiles:"
echo "    - $(ls "$DOTFILES_CLAUDE/agents" | wc -l) core agents (hot/warm tier)"
echo "    - $(ls -d "$DOTFILES_CLAUDE/skills"/*/ 2>/dev/null | wc -l) skills"
echo "    - $(ls "$DOTFILES_CLAUDE/commands" 2>/dev/null | wc -l) commands"
echo ""
echo "  Preserved locally:"
echo "    - Project history & session data"
echo "    - Local-only agents ($(ls "$CLAUDE_DIR/agents" | wc -l) total agents now)"
echo ""
echo "Tip: Run 'claude-stats' to see your session productivity & sentiment"
echo ""
