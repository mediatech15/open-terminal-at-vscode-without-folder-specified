#!/bin/bash

# Uninstallation script for Auto Terminal on Startup VS Code extension

set -e

EXTENSION_NAME="auto-terminal-on-startup"
VERSION="1.0.0"
VSCODE_EXTENSIONS_DIR="$HOME/.vscode/extensions"
TARGET_DIR="$VSCODE_EXTENSIONS_DIR/$EXTENSION_NAME-$VERSION"

echo "=== Auto Terminal on Startup - Uninstallation ==="
echo ""

# Check if extension is installed
if [ ! -d "$TARGET_DIR" ]; then
    echo "ℹ  Extension not found at: $TARGET_DIR"
    echo ""
    echo "Checking if installed via VSIX..."

    # Try to uninstall via code command
    if command -v code &> /dev/null; then
        code --uninstall-extension xiaolai.auto-terminal-on-startup 2>/dev/null || true
    fi

    echo ""
    echo "Uninstallation complete (or extension was not installed)"
    exit 0
fi

echo "Found extension at: $TARGET_DIR"
echo ""

read -p "Remove this extension? (y/N) " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Uninstallation cancelled"
    exit 0
fi

echo ""
echo "Removing extension..."
rm -rf "$TARGET_DIR"

if [ ! -d "$TARGET_DIR" ]; then
    echo "✅ Extension removed successfully!"
    echo ""
    echo "Please restart VS Code for changes to take effect"
    echo ""
else
    echo "❌ Failed to remove extension directory"
    exit 1
fi
