#!/bin/bash

# 🌳 Tree Todo - Installation Script
# Run: sudo ./install.sh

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
BINARY="src-tauri/target/release/todo-tree"

echo -e "${BLUE}╔════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║     🌳 Todo Tree - Installation            ║${NC}"
echo -e "${BLUE}╚════════════════════════════════════════════╝${NC}"
echo ""

# Check if running as root
if [ "$EUID" -ne 0 ]; then 
    echo -e "${RED}❌ Please run with sudo${NC}"
    echo "   Usage: sudo ./install.sh"
    exit 1
fi

# Check if binary exists
if [ ! -f "$BINARY" ]; then
    echo -e "${RED}❌ Binary not found!${NC}"
    echo ""
    echo "Please build first:"
    echo "  1. npm install"
    echo "  2. npm run tauri build"
    echo ""
    exit 1
fi

# Clean up old installations
echo -e "${BLUE}Cleaning up old installations...${NC}"
rm -rf /opt/tree-todo /opt/todo-tree
rm -f "$BIN_DIR/tree-todo" "$BIN_DIR/todo-tree"
rm -f "$DESKTOP_FILE"
rm -f "$ICON_DIR/tree-todo.png" "$ICON_DIR/todo-tree.png"
echo ""

echo -e "${BLUE}Installing Todo Tree...${NC}"
echo ""

# Create directories
echo -e "[1/6] Creating directories..."
mkdir -p "$INSTALL_DIR"
mkdir -p "$ICON_DIR"

# Copy binary
echo -e "[2/6] Copying binary..."
cp "$BINARY" "$INSTALL_DIR/todo-tree"
chmod +x "$INSTALL_DIR/todo-tree"

# Create symlink
echo -e "[3/6] Creating symlink..."
ln -sf "$INSTALL_DIR/todo-tree" "$BIN_DIR/todo-tree"

# Copy icon
echo -e "[4/6] Installing icon..."
if [ -f "src-tauri/icons/128x128.png" ]; then
    cp "src-tauri/icons/128x128.png" "$ICON_DIR/tree-todo.png"
fi

# Create desktop entry
echo -e "[5/6] Creating desktop entry..."
cat > "$DESKTOP_FILE" << EOF
[Desktop Entry]
Name=Todo Tree
Comment=Organize your learning journey with nested tasks
Exec=/opt/todo-tree/todo-tree
Icon=todo-tree
Type=Application
Categories=Utility;Office;Education;
Keywords=todo;task;tree;learning;productivity;
StartupNotify=true
EOF

# Update desktop database
echo -e "[6/6] Updating desktop database..."
update-desktop-database 2>/dev/null || true

echo ""
echo -e "${GREEN}╔════════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║     ✅ Installation Complete!              ║${NC}"
echo -e "${GREEN}╚════════════════════════════════════════════╝${NC}"
echo ""

# Ask about keyboard shortcut
echo -e "${BLUE}Would you like to setup keyboard shortcut (Super + M)?${NC}"
echo -e "${YELLOW}Press Y to setup, or Enter to skip${NC}"
read -r -p "> " response

if [[ "$response" =~ ^[Yy]$ ]]; then
    echo ""
    echo -e "${BLUE}Setting up keyboard shortcut...${NC}"
    echo ""
    
    # Get binary path
    BINARY_PATH="$INSTALL_DIR/todo-tree"
    
    # Detect desktop environment
    DESKTOP_SESSION=$(echo "$XDG_CURRENT_DESKTOP" | tr '[:upper:]' '[:lower:]')
    
    case "$DESKTOP_SESSION" in
        *gnome*|*ubuntu*|*pop*)
            echo -e "${GREEN}Configuring GNOME shortcut...${NC}"
            
            gsettings set org.gnome.settings-daemon.plugins.media-keys custom-keybindings "['/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0/']"
            gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0/ name "Todo Tree"
            gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0/ command "$BINARY_PATH"
            gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0/ binding "<Super>m"
            
            echo -e "${GREEN}✅ Keyboard shortcut configured!${NC}"
            ;;
            
        *kde*|*plasma*)
            echo -e "${YELLOW}KDE detected - Manual setup required${NC}"
            echo ""
            echo "Go to: System Settings → Shortcuts → Custom Shortcuts"
            echo "  Name: Tree Todo"
            echo "  Trigger: Super + M"
            echo "  Action: $BINARY_PATH"
            ;;
            
        *xfce*)
            echo -e "${GREEN}Configuring XFCE shortcut...${NC}"
            
            xfconf-query -c xfce4-keyboard-shortcuts -p "/commands/custom/<Super>m" -n -t string -s "$BINARY_PATH"
            
            echo -e "${GREEN}✅ Keyboard shortcut configured!${NC}"
            ;;
            
        *)
            echo -e "${YELLOW}Desktop not automatically detected${NC}"
            echo ""
            echo "Manual setup:"
            echo "  Settings → Keyboard → Shortcuts → Custom"
            echo "  Name: Tree Todo"
            echo "  Command: $BINARY_PATH"
            echo "  Shortcut: Super + M"
            ;;
    esac
    echo ""
fi

echo -e "${GREEN}╔════════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║     ✅ All Done!                           ║${NC}"
echo -e "${GREEN}╚════════════════════════════════════════════╝${NC}"
echo ""
echo -e "${BLUE}How to run Todo Tree:${NC}"
echo "  • Terminal:     ${GREEN}todo-tree &${NC}"
echo "  • Menu:         Click 'Todo Tree' in applications"
echo "  • Shortcut:     Press Super + M (if configured)"
echo ""
echo -e "${YELLOW}Note: The warning about webkit cache is normal and harmless.${NC}"
echo ""
echo -e "${BLUE}To uninstall:${NC}"
echo "  ${YELLOW}sudo ./uninstall.sh${NC}"
echo ""
