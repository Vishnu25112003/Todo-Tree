#!/bin/bash

# 🌳 Todo Tree - Uninstallation Script
# Run: sudo ./uninstall.sh

set -e

GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m'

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

echo -e "${BLUE}Uninstalling Todo Tree / Tree Todo...${NC}"
echo ""

# Remove installation directories (both old and new names)
echo -e "[1/6] Removing installation directories..."
rm -rf /opt/tree-todo
rm -rf /opt/todo-tree

# Remove symlinks
echo -e "[2/6] Removing symlinks..."
rm -f /usr/local/bin/tree-todo
rm -f /usr/local/bin/todo-tree

# Remove desktop files
echo -e "[3/6] Removing desktop entries..."
rm -f /usr/share/applications/tree-todo.desktop
rm -f /usr/share/applications/todo-tree.desktop

# Remove icons
echo -e "[4/6] Removing icons..."
rm -f /usr/share/icons/hicolor/128x128/apps/tree-todo.png
rm -f /usr/share/icons/hicolor/128x128/apps/todo-tree.png

# Remove keyboard shortcut (GNOME)
echo -e "[5/6] Removing keyboard shortcut..."
gsettings reset org.gnome.settings-daemon.plugins.media-keys custom-keybindings 2>/dev/null || true

# Update desktop database
echo -e "[6/6] Updating desktop database..."
update-desktop-database 2>/dev/null || true

echo ""
echo -e "${GREEN}╔════════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║     ✅ Uninstallation Complete!            ║${NC}"
echo -e "${GREEN}╚════════════════════════════════════════════╝${NC}"
echo ""
echo "Todo Tree / Tree Todo has been completely removed from your system."
echo ""
echo -e "${BLUE}To reinstall:${NC}"
echo "  ${YELLOW}sudo ./install.sh${NC}"
echo ""
