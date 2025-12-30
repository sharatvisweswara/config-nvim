# Neovim Plugins Cheat Sheet

Quick reference for all installed plugins and their keybindings.

---

## 🎯 Core Keybindings

### Leader Key
**`Space`** - Your leader key (press and wait 500ms to see all available commands)

### Essential Commands
| Key | Action | Mode |
|-----|--------|------|
| `Space w` | Save file | Normal |
| `Space q` | Quit | Normal |
| `Space r` | Reload config | Normal |
| `Space /` | Clear search highlight | Normal |

---

## 🔍 which-key (Discoverability)

**What it does:** Shows available keybindings as you type

### Usage
- Press `Space` and wait → See all leader commands
- Press `g` and wait → See all g-prefix commands
- Press `z` and wait → See all fold commands
- Works with ANY prefix key!

### No commands needed - it just works automatically!

---

## 🔭 Telescope (Fuzzy Finder)

**What it does:** Search for files, text, commands, keymaps, etc.

### Keybindings
| Key | Action | Description |
|-----|--------|-------------|
| `Space ff` | Find files | Fuzzy search for files |
| `Space fg` | Live grep | Search text across files |
| `Space fb` | Buffers | List open buffers |
| `Space fh` | Help tags | Search Vim help |
| `Space fk` | **Keymaps** | Search ALL keybindings ⭐ |
| `Space fc` | **Commands** | Search ALL commands ⭐ |

### Inside Telescope Window
| Key | Action |
|-----|--------|
| `Ctrl+j/k` or `↓/↑` | Navigate results |
| `Enter` | Open selected item |
| `Esc` | Close Telescope |
| `Ctrl+u/d` | Scroll preview up/down |
| Type anything | Filter results |

### Pro Tips
- `Space fk` then search "cmd" → Find all Cmd keybindings
- `Space fc` then search "markdown" → Find markdown commands
- `Space ff` is the fastest way to open files

---

## 🌲 nvim-tree (File Explorer)

**What it does:** Sidebar file browser like VSCode

### Main Keybinding
| Key | Action |
|-----|--------|
| `Space e` | Toggle file tree |

### Inside the Tree
| Key | Action |
|-----|--------|
| `Enter` or `o` | Open file/folder |
| `a` | Add new file |
| `d` | Delete file |
| `r` | Rename file |
| `x` | Cut file |
| `c` | Copy file |
| `p` | Paste file |
| `R` | Refresh tree |
| `H` | Toggle hidden files |
| `?` | **Show ALL keybindings** |
| `q` | Close tree |
| `Ctrl+]` | CD into directory |
| `-` | Go up a directory |

### Pro Tip
Press `?` while in the tree to see the complete list of commands!

---

## 📝 Markdown Preview

**What it does:** Live preview markdown in your browser

### Keybindings (Only in Markdown files)
| Key | Action |
|-----|--------|
| `Space mp` | Preview markdown |
| `Space ms` | Stop preview |
| `Space mt` | Toggle preview |

### Features
- Live updates as you type
- Custom CSS (Gruvbox dark theme)
- Opens in your default browser

### Files
- CSS: `~/.config/nvim/markdown-custom.css`
- Highlight: `~/.config/nvim/markdown-highlight.css`

---

## 🤖 GitHub Copilot

**What it does:** AI-powered code completion

### Main Keybindings
| Key | Action |
|-----|--------|
| `Tab` | Accept suggestion |
| `Alt+]` | Next suggestion |
| `Alt+[` | Previous suggestion |
| `Ctrl+]` | Dismiss suggestion |

### Commands
| Command | Action |
|---------|--------|
| `:Copilot enable` | Turn on Copilot |
| `:Copilot disable` | Turn off Copilot |
| `:Copilot status` | Check status |
| `:Copilot panel` | Open suggestion panel (see alternatives) |

### How It Works
1. Start typing or write a comment
2. Grey "ghost text" appears with suggestion
3. Press `Tab` to accept
4. Keep typing to ignore it

### Pro Tips
- Write descriptive comments for better suggestions
- Use `:Copilot disable` when you want to think without suggestions
- `:Copilot panel` shows multiple options if the first isn't perfect

---

## 🎨 GUI-Specific Keybindings

**Only work in VimR/Neovide (not terminal)**

### Copy/Paste (Neovide)
| Key | Action | Mode |
|-----|--------|------|
| `Cmd+C` | Copy to clipboard | Normal, Visual |
| `Cmd+V` | Paste from clipboard | Normal, Insert, Command |

### Save (All GUIs)
| Key | Action | Mode |
|-----|--------|------|
| `Cmd+S` | Save file | Normal, Insert |

### Navigation
| Key | Action |
|-----|--------|
| `Ctrl+h/j/k/l` | Move between windows |
| `Alt+j/k` | Move lines up/down |

---

## 📋 Built-in Vim Commands (Worth Remembering)

### Window Management
| Key | Action |
|-----|--------|
| `:split` or `:sp` | Horizontal split |
| `:vsplit` or `:vs` | Vertical split |
| `Ctrl+w q` | Close window |
| `Ctrl+w o` | Close all but current |

### Buffer Management
| Command | Action |
|---------|--------|
| `:bnext` or `:bn` | Next buffer |
| `:bprev` or `:bp` | Previous buffer |
| `:bd` | Close buffer |
| `:buffers` or `:ls` | List all buffers |

### Useful Commands
| Command | Action |
|---------|--------|
| `:e filename` | Open/create file |
| `:w` | Save |
| `:wq` or `ZZ` | Save and quit |
| `:q!` | Quit without saving |
| `:source %` | Reload current file |
| `:messages` | Show message history |
| `:help keyword` | Open help |

---

## 🔧 Configuration

### Quick Config Access
```vim
" Open config in split
:vsplit ~/.config/nvim/init.vim

" Or from command line
nvim ~/.config/nvim/init.vim
```

### After Editing Config
1. Save with `:w` or `Space w`
2. Reload with `Space r`
3. Test your changes

### Install New Plugins
1. Add `Plug 'author/plugin-name'` to init.vim
2. Save and reload
3. Run `:PlugInstall`
4. Reload again with `Space r`

---

## 🆘 Troubleshooting

### Check Keybindings
```vim
:map <key>              " Check what a key does
:nmap <D-s>             " Check Cmd-S in normal mode
:verbose nmap <D-s>     " Show where it was defined
```

### Use Telescope
```vim
Space fk                " Search all keymaps
Space fc                " Search all commands
```

### Plugin Issues
```vim
:PlugStatus             " Check plugin status
:PlugInstall            " Install missing plugins
:PlugUpdate             " Update all plugins
:PlugClean              " Remove unused plugins
```

### See Errors
```vim
:messages               " Show message history
:checkhealth            " Check Neovim health
```

---

## 📍 Quick Reference

### Most Used Keybindings
1. **`Space`** - Wait to see all commands (which-key)
2. **`Space ff`** - Find files (telescope)
3. **`Space fk`** - Search keybindings (telescope)
4. **`Space e`** - Toggle file tree (nvim-tree)
5. **`Space r`** - Reload config
6. **`Space w`** - Save file
7. **`Tab`** - Accept Copilot suggestion

### When Stuck
- Press `Space` and wait → See available commands
- Press `Space fk` → Search for keybindings
- Press `?` in nvim-tree → See tree commands
- Type `:help <topic>` → Read documentation

### Memory Aids
- **Space f** = **F**ind (files, grep, keymaps, commands)
- **Space m** = **M**arkdown (preview, stop, toggle)
- **Space e** = **E**xplorer (file tree)
- **Space r** = **R**eload config
- **Space w** = **W**rite (save)
- **Space q** = **Q**uit

---

## 🎓 Learning Path

### Week 1: Core Navigation
- Use `Space` to discover commands
- Practice `Space ff` for opening files
- Use `Space e` for file tree

### Week 2: Search & Discovery
- Master `Space fk` for finding keybindings
- Use `Space fg` to search in files
- Get comfortable with Telescope navigation

### Week 3: Productivity
- Let Copilot help with completions
- Use `Space r` frequently while tweaking config
- Learn tree operations (`a`, `d`, `r` in nvim-tree)

### Advanced
- Customize keybindings in init.vim
- Add new plugins
- Create your own which-key groups

---

**Remember:** When in doubt, press `Space` and wait, or use `Space fk` to search for keybindings!

**Config location:** `~/Projects/nvim/init.vim`

**Reload config:** `Space r`

**View this cheat sheet:** `nvim ~/Projects/nvim/CHEAT-SHEET.md`
