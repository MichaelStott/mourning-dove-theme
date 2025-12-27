#!/bin/bash

# Verification script for Mourning Dove Theme installation
# Run this after copying files to ~/.vscode/extensions/mourning-dove-theme

# Try to find the extension directory (it should follow publisher.extension-name-version pattern)
EXT_DIR="$HOME/.vscode/extensions/your-publisher-name.mourning-dove-theme-0.1.0"

echo "Verifying Mourning Dove Theme installation..."
echo ""

# Check if directory exists
if [ ! -d "$EXT_DIR" ]; then
    echo "❌ ERROR: Extension directory not found at: $EXT_DIR"
    echo ""
    echo "   VS Code requires the folder name to follow: publisher.extension-name-version"
    echo "   Based on your package.json, it should be:"
    echo "   Michael Stott.mourning-dove-theme-0.1.0"
    echo ""
    echo "   Make sure you've copied the theme files with the correct folder name."
    exit 1
fi

echo "✓ Extension directory exists: $EXT_DIR"
echo ""

# Check for package.json
if [ ! -f "$EXT_DIR/package.json" ]; then
    echo "❌ ERROR: package.json not found in extension directory"
    echo "   Expected: $EXT_DIR/package.json"
    exit 1
fi

echo "✓ package.json found"
echo ""

# Check for themes directory
if [ ! -d "$EXT_DIR/themes" ]; then
    echo "❌ ERROR: themes directory not found"
    echo "   Expected: $EXT_DIR/themes/"
    exit 1
fi

echo "✓ themes directory found"
echo ""

# Check for theme file
if [ ! -f "$EXT_DIR/themes/mourning-dove-color-theme.json" ]; then
    echo "❌ ERROR: Theme file not found"
    echo "   Expected: $EXT_DIR/themes/mourning-dove-color-theme.json"
    exit 1
fi

echo "✓ Theme file found: mourning-dove-color-theme.json"
echo ""

# Check file permissions
if [ ! -r "$EXT_DIR/package.json" ]; then
    echo "⚠ WARNING: package.json is not readable"
    echo "   Try: chmod 644 $EXT_DIR/package.json"
fi

echo ""
echo "✅ All files are in place!"
echo ""
echo "Next steps:"
echo "1. Fully close and restart VS Code (not just reload)"
echo "2. Press Ctrl+K Ctrl+T to open theme selector"
echo "3. Look for 'Mourning Dove' in the list"
