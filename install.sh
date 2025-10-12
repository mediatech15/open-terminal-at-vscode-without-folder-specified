#!/bin/bash

# Installation script for Auto Terminal on Startup VS Code extension

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
EXTENSION_NAME="auto-terminal-on-startup"
VERSION="1.0.0"
VSCODE_EXTENSIONS_DIR="$HOME/.vscode/extensions"

echo "=== Auto Terminal on Startup - Installation ==="
echo ""

# Check if VS Code is installed
if ! command -v code &> /dev/null; then
    echo "❌ VS Code 'code' command not found in PATH"
    echo "   Please install VS Code command line tools:"
    echo "   1. Open VS Code"
    echo "   2. Press Cmd+Shift+P"
    echo "   3. Type 'Shell Command: Install code command in PATH'"
    exit 1
fi

echo "✓ VS Code found: $(which code)"
echo ""

# Method 1: Try to install using VSIX (recommended)
echo "Method 1: Installing via VSIX package..."
echo ""

# Check if vsce is installed
if command -v vsce &> /dev/null; then
    echo "  ✓ vsce found, creating VSIX package..."

    cd "$SCRIPT_DIR"
    vsce package --out "$SCRIPT_DIR/$EXTENSION_NAME-$VERSION.vsix" 2>&1

    if [ -f "$SCRIPT_DIR/$EXTENSION_NAME-$VERSION.vsix" ]; then
        echo "  ✓ VSIX package created"
        echo ""
        echo "  Installing extension..."
        code --install-extension "$SCRIPT_DIR/$EXTENSION_NAME-$VERSION.vsix"

        if [ $? -eq 0 ]; then
            echo ""
            echo "✅ Extension installed successfully via VSIX!"
            echo ""
            echo "Next steps:"
            echo "  1. Restart VS Code"
            echo "  2. Launch VS Code without opening a folder"
            echo "  3. Terminal should open automatically in editor area"
            exit 0
        else
            echo "  ⚠️  VSIX installation failed, trying Method 2..."
            echo ""
        fi
    else
        echo "  ⚠️  VSIX creation failed, trying Method 2..."
        echo ""
    fi
else
    echo "  ℹ  vsce not found, skipping VSIX method"
    echo "  (Install with: npm install -g @vscode/vsce)"
    echo ""
fi

# Method 2: Copy to extensions directory
echo "Method 2: Installing by copying to extensions directory..."
echo ""

TARGET_DIR="$VSCODE_EXTENSIONS_DIR/$EXTENSION_NAME-$VERSION"

# Remove existing installation
if [ -d "$TARGET_DIR" ]; then
    echo "  Removing existing installation..."
    rm -rf "$TARGET_DIR"
fi

# Copy extension files
echo "  Copying extension files to: $TARGET_DIR"
mkdir -p "$TARGET_DIR"
cp "$SCRIPT_DIR/package.json" "$TARGET_DIR/"
cp "$SCRIPT_DIR/extension.js" "$TARGET_DIR/"
cp "$SCRIPT_DIR/README.md" "$TARGET_DIR/"

echo "  ✓ Files copied"
echo ""

# Verify installation
if [ -f "$TARGET_DIR/extension.js" ] && [ -f "$TARGET_DIR/package.json" ]; then
    echo "✅ Extension installed successfully!"
    echo ""
    echo "Installation location: $TARGET_DIR"
    echo ""
    echo "Next steps:"
    echo "  1. Restart VS Code (Cmd+Q then reopen)"
    echo "  2. Launch VS Code without opening a folder"
    echo "  3. Terminal should open automatically in editor area"
    echo ""
    echo "To verify installation:"
    echo "  code --list-extensions | grep auto-terminal"
    echo ""
    echo "To configure:"
    echo "  Add to settings.json:"
    echo "    \"autoTerminal.enabled\": true"
    echo "    \"autoTerminal.onlyWhenNoFolder\": true"
    echo ""
    echo "To uninstall:"
    echo "  ./uninstall.sh"
    echo "  or"
    echo "  rm -rf $TARGET_DIR"
else
    echo "❌ Installation failed"
    exit 1
fi
