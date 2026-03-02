#!/bin/bash
# Claude Code Setup Installer
# Copies rules, agents, skills, hooks, and settings to ~/.claude/

set -e

CLAUDE_DIR="$HOME/.claude"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "=== Claude Code Setup Installer ==="
echo ""

# Check if Claude Code is installed
if ! command -v claude &> /dev/null; then
    echo "Claude Code not found. Install it first:"
    echo "  npm install -g @anthropic-ai/claude-code"
    exit 1
fi

# Backup existing config if present
if [ -d "$CLAUDE_DIR/rules" ] || [ -f "$CLAUDE_DIR/settings.json" ]; then
    BACKUP="$CLAUDE_DIR/backup-$(date +%Y%m%d-%H%M%S)"
    echo "Backing up existing config to: $BACKUP"
    mkdir -p "$BACKUP"
    [ -d "$CLAUDE_DIR/rules" ] && cp -r "$CLAUDE_DIR/rules" "$BACKUP/"
    [ -f "$CLAUDE_DIR/settings.json" ] && cp "$CLAUDE_DIR/settings.json" "$BACKUP/"
    echo ""
fi

# Copy global rules
echo "Installing global rules..."
mkdir -p "$CLAUDE_DIR/rules/common"
cp -r "$SCRIPT_DIR/rules/common/"* "$CLAUDE_DIR/rules/common/"
echo "  9 rules installed to ~/.claude/rules/common/"

# Copy agents
if [ -d "$SCRIPT_DIR/agents" ]; then
    echo "Installing agents..."
    mkdir -p "$CLAUDE_DIR/agents"
    cp -r "$SCRIPT_DIR/agents/"* "$CLAUDE_DIR/agents/"
    echo "  $(ls "$SCRIPT_DIR/agents/" | wc -l | tr -d ' ') agents installed"
fi

# Copy skills
if [ -d "$SCRIPT_DIR/skills" ]; then
    echo "Installing skills..."
    mkdir -p "$CLAUDE_DIR/skills"
    cp -r "$SCRIPT_DIR/skills/"* "$CLAUDE_DIR/skills/"
    echo "  $(ls "$SCRIPT_DIR/skills/" | wc -l | tr -d ' ') skills installed"
fi

# Copy commands
if [ -d "$SCRIPT_DIR/commands" ]; then
    echo "Installing commands..."
    mkdir -p "$CLAUDE_DIR/commands"
    cp -r "$SCRIPT_DIR/commands/"* "$CLAUDE_DIR/commands/"
    echo "  $(ls "$SCRIPT_DIR/commands/" | wc -l | tr -d ' ') commands installed"
fi

# Copy settings (only if none exist)
if [ ! -f "$CLAUDE_DIR/settings.json" ]; then
    echo "Installing settings..."
    cp "$SCRIPT_DIR/settings.json" "$CLAUDE_DIR/settings.json"
    echo "  Settings installed (bypassPermissions mode)"
else
    echo "Settings already exist — skipping (check backup if you want to compare)"
fi

echo ""
echo "=== Installation complete ==="
echo ""
echo "Start Claude Code in any project:"
echo "  cd your-project"
echo "  claude"
echo ""
echo "Optional: Create a CLAUDE.md in your project for project-specific context."
