# Neovim Configuration (lazy.nvim)

Personal Neovim configuration for macOS GUI clients (VimR and Neovide) using lazy.nvim plugin manager and modular Lua structure.

## Structure

```
nvim/
├── init.lua                    # Entry point
├── lua/
│   ├── config/
│   │   ├── init.lua           # Load all config modules
│   │   ├── options.lua        # General vim settings
│   │   ├── keymaps.lua        # Global keymaps
│   │   └── autocmds.lua       # Autocommands and functions
│   └── plugins/
│       ├── init.lua           # lazy.nvim bootstrap
│       ├── colorscheme.lua    # gruvbox
│       ├── ui.lua             # lualine, bufferline, nvim-tree
│       ├── editor.lua         # telescope, which-key, copilot
│       └── markdown.lua       # markdown-preview
├── markdown-custom.css         # Custom markdown preview styling
├── markdown-highlight.css      # Syntax highlighting for markdown
└── CHEAT-SHEET.md             # Complete keybinding reference
```

## Features

- 🚀 **Fast startup**: Lazy-loaded plugins for optimal performance
- 🎨 **Gruvbox theme**: Dark colorscheme with fallback
- 🔍 **Telescope**: Fuzzy finder for files, text, commands, and keymaps
- 🌲 **File explorer**: nvim-tree with sidebar navigation
- 📝 **Markdown preview**: Live browser preview with custom CSS
- 🤖 **GitHub Copilot**: AI-powered code completion
- ⌨️ **Which-key**: Keybinding discovery on-demand
- 💻 **GUI support**: Optimized for VimR and Neovide with native macOS keybindings

## Lazy Loading Behavior

| Plugin | Load Trigger |
|--------|-------------|
| gruvbox | Immediate (priority) |
| lualine | After startup (~100ms) |
| bufferline | After startup (~100ms) |
| nvim-tree | When pressing `<leader>e` or running `:NvimTreeToggle` |
| telescope | When pressing `<leader>f*` or running `:Telescope` |
| which-key | After startup (~100ms) |
| copilot | When entering insert mode |
| markdown-preview | When opening markdown files |

## Key Commands

| Command | Description |
|---------|-------------|
| `:Lazy` | Open lazy.nvim plugin manager UI |
| `:Lazy update` | Update all plugins |
| `:Lazy sync` | Install missing + update existing + clean unused |
| `:Lazy clean` | Remove unused plugins |
| `:Lazy profile` | Profile startup time |
| `<Space>` | Show which-key menu |
| `<Space>r` | Reload configuration |

## Troubleshooting

### Plugins not installing
```vim
:Lazy sync
```

### Which-key not showing keymaps
Wait ~500ms after pressing `<Space>` (delay setting)

### Markdown CSS not loading
Verify files exist:
```bash
ls -la ~/.config/nvim/markdown-*.css
```

### GUI fonts not working
For VimR: Ensure "FiraCodeNFM-Reg" is installed
For Neovide: Ensure "FiraCode Nerd Font Mono" is installed

### Copilot not working
Authenticate after first install:
```vim
:Copilot setup
```

## Reverting to Old Config

```bash
rm -rf ~/.config/nvim
mv ~/.config/nvim.backup ~/.config/nvim
```

## Further Customization

- Edit `lua/config/options.lua` for vim settings
- Edit `lua/config/keymaps.lua` for global keymaps
- Edit `lua/plugins/*.lua` for plugin-specific settings
- Add new plugins by creating files in `lua/plugins/`

## Resources

- [lazy.nvim documentation](https://github.com/folke/lazy.nvim)
- [Neovim Lua guide](https://neovim.io/doc/user/lua-guide.html)
- Current config backup: `~/.config/nvim.backup/`
