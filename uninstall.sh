#!/bin/bash

# 🌳 Todo Tree - Uninstallation Script
# Run: sudo ./uninstall.sh

set -e

GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m'

INSTALL_DIR="/opt/todo-tree"
BIN_DIR="/usr/local/bin"
DESKTOP_FILE="/usr/share/applications/todo-tree.desktop"
ICON_DIR="/usr/share/icons/hicolor/128x128/apps"

echo -e "${BLUE}╔════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║   🌳 Todo Tree - Uninstallation            ║${NC}"
echo -e "${BLUE}╚════════════════════════════════════════════╝${NC}"
echo ""

# Check if running as root
if [ "$EUID" -ne 0 ]; then 
    echo -e "${RED}❌ Please run with sudo${NC}"
    echo "   Usage: sudo ./uninstall.sh"
    exit 1
fi

echo -e "${BLUE}Uninstalling Todo Tree...${NC}"
echo ""

# Remove installation directory
echo -e "[1/5] Removing installation directory..."
rm -rf "$INSTALL_DIR"

# Remove symlink
echo -e "[2/5] Removing symlink..."
rm -f "$BIN_DIR/todo-tree"

# Remove desktop file
echo -e "[3/5] Removing desktop entry..."
rm -f "$DESKTOP_FILE"

# Remove icon
echo -e "[4/5] Removing icon..."
rm -f "$ICON_DIR/todo-tree.png"

# Remove keyboard shortcut (GNOME)
echo -e "[5/5] Removing keyboard shortcut..."
gsettings reset org.gnome.settings-daemon.plugins.media-keys custom-keybindings 2>/dev/null || true

# Update desktop database
update-desktop-database 2>/dev/null || true

echo ""
echo -e "${GREEN}╔════════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║     ✅ Uninstallation Complete!            ║${NC}"
echo -e "${GREEN}╚════════════════════════════════════════════╝${NC}"
echo ""
echo "Todo Tree has been completely removed from your system."
echo ""
echo -e "${BLUE}To reinstall:${NC}"
echo "  ${YELLOW}sudo ./install.sh${NC}"
echo ""
