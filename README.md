# 🌳 Todo Tree

A tree-based todo application for learning flow management with nested tasks.

![Version](https://img.shields.io/badge/version-1.0.0-blue.svg)
![License](https://img.shields.io/badge/license-MIT-green.svg)

## ✨ Features

- ✅ **Nested Tasks** - Create unlimited tree-structured todos
- ✅ **Auto-Complete** - Parents complete when all children done
- ✅ **Expand/Collapse** - Organize complex task hierarchies
- ✅ **Persistent Storage** - Data saved automatically (localStorage)
- ✅ **Desktop App** - Native Linux application (AppImage, DEB, RPM)
- ✅ **Keyboard Shortcut** - Open with Super + M
- ✅ **Modern UI** - Beautiful gradient design with smooth animations

## 🖥️ Tech Stack

- **Frontend:** React 18 + TypeScript
- **Styling:** Tailwind CSS
- **Desktop:** Tauri v1 (Rust backend)
- **Build:** Vite

## 📦 Installation

### Prerequisites

**Arch Linux:**
```bash
sudo pacman -S webkit2gtk libappindicator-gtk3 librsvg libsoup libxdo gtk3
```

**Ubuntu/Debian:**
```bash
sudo apt install libwebkit2gtk-4.0-dev libgtk-3-dev libappindicator3-dev librsvg2-dev
```

**Fedora:**
```bash
sudo dnf install webkit2gtk3-devel gtk3-devel libappindicator-gtk3-devel librsvg2-devel
```

### Build & Install

```bash
# Install dependencies
npm install

# Build the application
npm run tauri build

# Install (includes optional keyboard shortcut)
sudo ./install.sh
```

**Done!** Press `Super + M` to open Todo Tree anytime! 🎯

## 🚀 Usage

### Opening Todo Tree

| Method | Action |
|--------|--------|
| **Keyboard** | Press `Super + M` |
| **Menu** | Click "Todo Tree" in applications |
| **Terminal** | Run `todo-tree &` |

### Managing Tasks

**Add Task:**
1. Type in the input field at top
2. Press Enter or click "Add Task"

**Add Child Task:**
1. Click the **+** button next to any task
2. Enter child task name
3. Press Enter

**Complete Task:**
- Click the checkbox
- Parent auto-completes when all children done

**Delete Task:**
- Click the 🗑️ button (removes task and all children)

**Organize:**
- Click **▼** to expand/collapse branches

## 🛠️ Development

### Available Scripts

```bash
# Development mode
npm run tauri dev

# Build for production
npm run tauri build

# Install (with optional keyboard shortcut)
sudo ./install.sh

# Uninstall
sudo ./uninstall.sh
```

### Project Structure

```
tree-todo/
├── src/
│   ├── components/
│   │   ├── TodoItem.tsx    # Recursive task component
│   │   ├── TreeView.tsx    # Tree renderer
│   │   └── AddTodo.tsx     # Input component
│   ├── hooks/
│   │   └── useTodos.ts     # State management
│   ├── types/
│   │   └── todo.ts         # TypeScript interfaces
│   ├── App.tsx
│   └── main.tsx
├── src-tauri/              # Tauri backend (Rust)
├── install.sh              # Installation script
├── uninstall.sh            # Uninstallation script
├── package.json
└── README.md
```

### Data Structure

```typescript
interface Todo {
  id: string;
  title: string;
  completed: boolean;
  children: Todo[];
}
```

Example:
```json
{
  "id": "1",
  "title": "Learn Blockchain",
  "completed": false,
  "children": [
    {
      "id": "2",
      "title": "Understand Hashing",
      "completed": true,
      "children": []
    }
  ]
}
```

## 📋 Installation Scripts

**Install Todo Tree (with optional shortcut):**
```bash
sudo ./install.sh
```
During installation, you'll be asked if you want to setup the keyboard shortcut (Super + M). Press `Y` to enable or `Enter` to skip.

**Uninstall Todo Tree:**
```bash
sudo ./uninstall.sh
```

## 🗑️ Uninstall

Run the uninstall script:
```bash
sudo ./uninstall.sh
```

This removes:
- Application binary (`/opt/todo-tree`)
- Symlink (`/usr/local/bin/todo-tree`)
- Desktop entry
- Application icon
- Keyboard shortcut

## 📊 Application Sizes

| Package | Size | Location |
|---------|------|----------|
| Binary | 7.6 MB | `src-tauri/target/release/tree-todo` |
| DEB | 2.6 MB | `src-tauri/target/release/bundle/deb/` |
| RPM | 2.6 MB | `src-tauri/target/release/bundle/rpm/` |
| AppImage | 2.8 MB | `src-tauri/target/release/bundle/appimage/` |

## 🐛 Troubleshooting

**App closes when terminal closes:**
- Run with `tree-todo &` (background)
- Or use keyboard shortcut / applications menu

**Keyboard shortcut not working:**
- Re-run: `sudo ./install.sh --shortcut`
- Check in Settings → Keyboard → Shortcuts

**Command not found:**
- Ensure installed: `sudo ./install.sh --install`
- Check PATH includes `/usr/local/bin`

**Build fails:**
- Install system dependencies (see Prerequisites)
- Ensure Rust and Node.js are installed

## 📝 License

MIT License - See [LICENSE](LICENSE) file for details.

## 🎯 Roadmap

**v1 (Current):**
- ✅ Tree-structured todos
- ✅ Auto-complete parents
- ✅ Desktop application
- ✅ Keyboard shortcut

**Future (Planned):**
- 🔲 Dark mode
- 🔲 Export/Import JSON
- 🔲 Search & filter
- 🔲 Tags/Labels
- 🔲 Progress statistics

---

**Made with ❤️ for better learning flow**

**Quick Start:**
```bash
npm install && npm run tauri build
sudo ./install.sh
```
Then press **Super + M** to open! 🌳
