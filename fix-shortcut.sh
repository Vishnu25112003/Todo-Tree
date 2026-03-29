#!/bin/bash

# 🌳 Todo Tree - Fix Keyboard Shortcut
# Run: sudo ./fix-shortcut.sh

set -e

GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m'

echo -e "${BLUE}╔════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║  🌳 Todo Tree - Fix Keyboard Shortcut     ║${NC}"
echo -e "${BLUE}╚════════════════════════════════════════════╝${NC}"
echo ""

# Check if running as root
if [ "$EUID" -ne 0 ]; then 
    echo -e "${RED}❌ Please run with sudo${NC}"
    echo "   Usage: sudo ./fix-shortcut.sh"
    exit 1
fi

# Check if installed
if [ ! -f "/opt/todo-tree/todo-tree" ] && [ ! -f "/opt/tree-todo/tree-todo" ]; then
    echo -e "${RED}❌ Todo Tree not installed!${NC}"
    echo ""
    echo "Install first:"
    echo "  sudo ./install.sh"
    echo ""
    exit 1
fi

# Get binary path (prefer new installation)
if [ -f "/opt/todo-tree/todo-tree" ]; then
    BINARY_PATH="/opt/todo-tree/todo-tree"
    INSTALL_NAME="Todo Tree"
else
    BINARY_PATH="/opt/tree-todo/tree-todo"
    INSTALL_NAME="Tree Todo"
fi

echo -e "${BLUE}Fixing keyboard shortcut...${NC}"
echo ""

# Detect desktop environment
DESKTOP_SESSION=$(echo "$XDG_CURRENT_DESKTOP" | tr '[:upper:]' '[:lower:]')

case "$DESKTOP_SESSION" in
    *gnome*|*ubuntu*|*pop*)
        echo -e "${GREEN}Configuring GNOME shortcut...${NC}"
        
        # Get existing custom keybindings
        EXISTING_BINDINGS=$(gsettings get org.gnome.settings-daemon.plugins.media-keys custom-keybindings 2>/dev/null || echo "[]")
        
        # Check if custom0 exists and update it
        CUSTOM0_NAME=$(gsettings get org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0/ name 2>/dev/null || echo "")
        
        if [[ "$CUSTOM0_NAME" == *"Todo"* ]] || [[ "$CUSTOM0_NAME" == *"Tree"* ]]; then
            echo -e "📝 Updating existing shortcut..."
            gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0/ name "$INSTALL_NAME"
            gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0/ command "$BINARY_PATH"
            gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0/ binding "<Super>m"
        else
            echo -e "📝 Creating new shortcut..."
            # Add to existing bindings
            if [ "$EXISTING_BINDINGS" == "[]" ]; then
                NEW_BINDINGS="['/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0/']"
            else
                # Check if custom0 already exists in the list
                if [[ "$EXISTING_BINDINGS" != *"custom0"* ]]; then
                    NEW_BINDINGS="${EXISTING_BINDINGS%]}, '/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0/']"
                else
                    NEW_BINDINGS="$EXISTING_BINDINGS"
                fi
            fi
            
            gsettings set org.gnome.settings-daemon.plugins.media-keys custom-keybindings "$NEW_BINDINGS"
            gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0/ name "$INSTALL_NAME"
            gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0/ command "$BINARY_PATH"
            gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0/ binding "<Super>m"
        fi
        
        echo -e "${GREEN}✅ Keyboard shortcut fixed!${NC}"
        echo ""
        echo "Press ${YELLOW}Super + M${NC} to open $INSTALL_NAME"
        ;;
        
    *kde*|*plasma*)
        echo -e "${YELLOW}KDE detected - Manual setup required${NC}"
        echo ""
        echo "Go to: System Settings → Shortcuts → Custom Shortcuts"
        echo "  Name: $INSTALL_NAME"
        echo "  Trigger: Super + M"
        echo "  Action: $BINARY_PATH"
        ;;
        
    *xfce*)
        echo -e "${GREEN}Configuring XFCE shortcut...${NC}"
        
        xfconf-query -c xfce4-keyboard-shortcuts -p "/commands/custom/<Super>m" -n -t string -s "$BINARY_PATH" 2>/dev/null || \
        xfconf-query -c xfce4-keyboard-shortcuts -p "/commands/custom/<Super>m" -t string -s "$BINARY_PATH"
        
        echo -e "${GREEN}✅ Keyboard shortcut configured!${NC}"
        echo ""
        echo "Press ${YELLOW}Super + M${NC} to open $INSTALL_NAME"
        ;;
        
    *)
        echo -e "${YELLOW}Desktop not automatically detected${NC}"
        echo ""
        echo "Manual setup:"
        echo "  Settings → Keyboard → Shortcuts → Custom"
        echo "  Name: $INSTALL_NAME"
        echo "  Command: $BINARY_PATH"
        echo "  Shortcut: Super + M"
        ;;
esac

echo ""
