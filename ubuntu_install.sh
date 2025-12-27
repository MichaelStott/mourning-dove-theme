#!/bin/bash

# Installation script for Mourning Dove Theme on Ubuntu/Linux
# This script automates the manual installation process

set -e  # Exit on error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Get the script directory (where this script is located)
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
EXT_NAME="mourning-dove-theme"

# Read version and publisher from package.json
if [ ! -f "$SCRIPT_DIR/package.json" ]; then
    echo -e "${RED}❌ ERROR: package.json not found in $SCRIPT_DIR${NC}"
    exit 1
fi

VERSION=$(grep -o '"version": "[^"]*"' "$SCRIPT_DIR/package.json" | cut -d'"' -f4)
PUBLISHER=$(grep -o '"publisher": "[^"]*"' "$SCRIPT_DIR/package.json" | cut -d'"' -f4)

if [ -z "$VERSION" ] || [ -z "$PUBLISHER" ]; then
    echo -e "${RED}❌ ERROR: Could not read version or publisher from package.json${NC}"
    exit 1
fi

# Construct the extension directory name
EXT_DIR_NAME="${PUBLISHER}.${EXT_NAME}-${VERSION}"
EXT_DIR="$HOME/.vscode/extensions/$EXT_DIR_NAME"

echo -e "${GREEN}Installing Mourning Dove Theme...${NC}"
echo ""
echo "Publisher: $PUBLISHER"
echo "Extension: $EXT_NAME"
echo "Version: $VERSION"
echo "Target directory: $EXT_DIR"
echo ""

# Check if VS Code extensions directory exists
if [ ! -d "$HOME/.vscode" ]; then
    echo -e "${YELLOW}Creating ~/.vscode directory...${NC}"
    mkdir -p "$HOME/.vscode"
fi

if [ ! -d "$HOME/.vscode/extensions" ]; then
    echo -e "${YELLOW}Creating ~/.vscode/extensions directory...${NC}"
    mkdir -p "$HOME/.vscode/extensions"
fi

# Check if extension already exists
if [ -d "$EXT_DIR" ]; then
    echo -e "${YELLOW}⚠ WARNING: Extension directory already exists: $EXT_DIR${NC}"
    read -p "Do you want to overwrite it? (y/N): " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        echo -e "${YELLOW}Installation cancelled.${NC}"
        exit 0
    fi
    echo -e "${YELLOW}Removing existing installation...${NC}"
    rm -rf "$EXT_DIR"
fi

# Create the extension directory
echo -e "${GREEN}Creating extension directory...${NC}"
mkdir -p "$EXT_DIR/themes"

# Copy necessary files
echo -e "${GREEN}Copying files...${NC}"

# Copy package.json
if [ ! -f "$SCRIPT_DIR/package.json" ]; then
    echo -e "${RED}❌ ERROR: package.json not found${NC}"
    exit 1
fi
cp "$SCRIPT_DIR/package.json" "$EXT_DIR/"

# Copy theme file
if [ ! -f "$SCRIPT_DIR/themes/mourning-dove-color-theme.json" ]; then
    echo -e "${RED}❌ ERROR: Theme file not found at $SCRIPT_DIR/themes/mourning-dove-color-theme.json${NC}"
    exit 1
fi
cp "$SCRIPT_DIR/themes/mourning-dove-color-theme.json" "$EXT_DIR/themes/"

# Verify installation
echo ""
echo -e "${GREEN}Verifying installation...${NC}"

ERRORS=0

# Check package.json
if [ ! -f "$EXT_DIR/package.json" ]; then
    echo -e "${RED}❌ ERROR: package.json not found in extension directory${NC}"
    ERRORS=$((ERRORS + 1))
else
    echo -e "${GREEN}✓ package.json found${NC}"
fi

# Check theme file
if [ ! -f "$EXT_DIR/themes/mourning-dove-color-theme.json" ]; then
    echo -e "${RED}❌ ERROR: Theme file not found${NC}"
    ERRORS=$((ERRORS + 1))
else
    echo -e "${GREEN}✓ Theme file found${NC}"
fi

# Validate JSON
if command -v python3 &> /dev/null; then
    if python3 -m json.tool "$EXT_DIR/package.json" > /dev/null 2>&1; then
        echo -e "${GREEN}✓ package.json is valid JSON${NC}"
    else
        echo -e "${RED}❌ ERROR: package.json has JSON syntax errors${NC}"
        ERRORS=$((ERRORS + 1))
    fi
fi

# Check file permissions
if [ ! -r "$EXT_DIR/package.json" ]; then
    echo -e "${YELLOW}⚠ WARNING: package.json is not readable, fixing permissions...${NC}"
    chmod 644 "$EXT_DIR/package.json"
fi

if [ ! -r "$EXT_DIR/themes/mourning-dove-color-theme.json" ]; then
    echo -e "${YELLOW}⚠ WARNING: Theme file is not readable, fixing permissions...${NC}"
    chmod 644 "$EXT_DIR/themes/mourning-dove-color-theme.json"
fi

echo ""

if [ $ERRORS -gt 0 ]; then
    echo -e "${RED}❌ Installation completed with errors. Please check the messages above.${NC}"
    exit 1
fi

echo -e "${GREEN}✅ Installation successful!${NC}"
echo ""
echo "Extension installed to: $EXT_DIR"
echo ""
echo -e "${YELLOW}Next steps:${NC}"
echo "1. Fully close and restart VS Code (close all windows, not just reload)"
echo "2. Press ${GREEN}Ctrl+K Ctrl+T${NC} (or ${GREEN}Cmd+K Cmd+T${NC} on macOS) to open theme selector"
echo "3. Look for 'Mourning Dove' in the list"
echo ""
echo "To verify the extension is recognized, run:"
echo "  ${GREEN}code --list-extensions | grep mourning${NC}"
echo ""

# Check if VS Code is installed and can detect the extension
if command -v code &> /dev/null; then
    echo -e "${GREEN}Checking if VS Code recognizes the extension...${NC}"
    if code --list-extensions 2>/dev/null | grep -qi "mourning\|$EXT_NAME"; then
        echo -e "${GREEN}✓ VS Code recognizes the extension!${NC}"
    else
        echo -e "${YELLOW}⚠ Extension not yet visible to VS Code (this is normal if VS Code is currently running)${NC}"
        echo "   Please restart VS Code completely for it to appear."
    fi
else
    echo -e "${YELLOW}⚠ VS Code 'code' command not found in PATH${NC}"
    echo "   If VS Code is installed, you may need to add it to your PATH"
fi

echo ""


