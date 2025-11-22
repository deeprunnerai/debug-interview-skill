#!/bin/bash

# Debug Interview - Installation Script
# This script installs the Claude skill for your team

set -e

SKILL_NAME="debug-interview"
SKILL_DIR="$HOME/.claude/skills/$SKILL_NAME"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "🚀 Installing Debug Interview Skill..."
echo ""

# Check if Claude skills directory exists
if [ ! -d "$HOME/.claude/skills" ]; then
    echo "📁 Creating Claude skills directory..."
    mkdir -p "$HOME/.claude/skills"
fi

# Check if skill already exists
if [ -d "$SKILL_DIR" ]; then
    echo "⚠️  Skill already installed at: $SKILL_DIR"
    read -p "Do you want to overwrite it? (y/N) " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        echo "❌ Installation cancelled"
        exit 1
    fi
    echo "🗑️  Removing existing installation..."
    rm -rf "$SKILL_DIR"
fi

# Copy skill files
echo "📦 Installing skill files..."
mkdir -p "$SKILL_DIR"

# Copy required files
cp "$SCRIPT_DIR/SKILL.md" "$SKILL_DIR/"
cp "$SCRIPT_DIR/skill.yaml" "$SKILL_DIR/"
cp "$SCRIPT_DIR/skill.prompt" "$SKILL_DIR/"
cp "$SCRIPT_DIR/README.md" "$SKILL_DIR/"
cp "$SCRIPT_DIR/package.json" "$SKILL_DIR/"

# Make files readable
chmod -R 644 "$SKILL_DIR"/*

echo ""
echo "✅ Installation complete!"
echo ""
echo "📍 Installed to: $SKILL_DIR"
echo ""
echo "🎯 Usage:"
echo "   1. Open Claude Code"
echo "   2. Type: Use the debug-interview skill"
echo "   3. Or simply: /debug-interview"
echo ""
echo "📚 Documentation: $SKILL_DIR/README.md"
echo ""
echo "Happy interviewing! 🎉"
