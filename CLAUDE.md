# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Repository Overview

This is a personal Neovim configuration repository for macOS GUI clients (VimR and Neovide). The configuration is based on VimScript with Lua blocks for plugin configuration.

## File Structure

- `init.vim` - Main Neovim configuration file (should be symlinked to `~/.config/nvim/init.vim`)
- `colors/gruvbox.vim` - Gruvbox colorscheme
- `markdown-custom.css` / `markdown-highlight.css` - Custom CSS for markdown preview
- `CHEAT-SHEET.md` - Complete reference for all keybindings and plugin usage
- `.archive/` - Historical documentation and configuration variations (ignored in git)

## Plugin Manager

Uses **vim-plug** for plugin management.

### Plugin installation workflow:
```vim
" 1. Add plugin to init.vim between plug#begin() and plug#end()
Plug 'author/plugin-name'

" 2. Reload config
:source ~/.config/nvim/init.vim

" 3. Install plugins
:PlugInstall

" 4. Reload config again
:source ~/.config/nvim/init.vim
```

### Other plugin commands:
- `:PlugStatus` - Check plugin status
- `:PlugUpdate` - Update all plugins
- `:PlugClean` - Remove unused plugins

## Installed Plugins

### Core plugins:
- `morhetz/gruvbox` - Colorscheme
- `iamcco/markdown-preview.nvim` - Live markdown preview in browser
- `folke/which-key.nvim` - Discoverability (shows keybindings)
- `nvim-telescope/telescope.nvim` - Fuzzy finder
- `nvim-tree/nvim-tree.lua` - File explorer
- `nvim-lualine/lualine.nvim` - Status line
- `akinsho/bufferline.nvim` - Buffer tabs
- `github/copilot.vim` - GitHub Copilot integration

## Configuration Architecture

The configuration is structured in clear sections:

1. **General Settings** - Basic Vim settings
2. **Plugin Manager Setup** - vim-plug with plugin list
3. **Plugin Configuration (Lua)** - Lua blocks for plugin setup, notably:
   - which-key setup with keybinding definitions
   - nvim-tree, lualine, bufferline setup
4. **Markdown Preview Settings** - Custom CSS paths and behavior
5. **GUI-Specific Settings** - Conditional blocks for VimR (`exists('g:vimr')`) and Neovide (`exists('g:neovide')`)
6. **Theme Configuration** - Gruvbox colorscheme with fallback
7. **Editor Appearance** - Line numbers, cursor, status line
8. **Indentation and Formatting** - 4-space tabs, wrapping, textwidth
9. **Search Settings** - Case-insensitive smart search
10. **Key Mappings** - Leader key (Space) and custom bindings
11. **File Type Specific Settings** - Language-specific indentation
12. **Custom Functions** - Strip trailing whitespace on save, return to last position

## Key Mappings

**Leader key**: `Space` (mapleader)

### Essential mappings:
- `Space w` - Save file
- `Space q` - Quit
- `Space r` - Reload config
- `Space /` - Clear search highlight

### Telescope (fuzzy finder):
- `Space ff` - Find files
- `Space fg` - Live grep (search text)
- `Space fb` - Buffers
- `Space fh` - Help tags
- `Space fk` - Keymaps (search all keybindings)
- `Space fc` - Commands (search all commands)

### File explorer:
- `Space e` - Toggle nvim-tree

### Markdown preview:
- `Space mp` - Preview markdown
- `Space ms` - Stop preview
- `Space mt` - Toggle preview

### GUI-specific (VimR/Neovide):
- `Cmd+S` - Save
- `Cmd+W` - Close buffer
- `Cmd+[` / `Cmd+]` - Previous/next buffer
- `Cmd+Z` - Undo
- `Cmd+Shift+Z` - Redo
- `Cmd+A` - Select all
- `Cmd+C` / `Cmd+V` - Copy/paste (Neovide only)

## Development Workflow

### Testing configuration changes:
```vim
" 1. Edit init.vim
:e ~/.config/nvim/init.vim

" 2. Save
:w

" 3. Reload (two methods)
:source ~/.config/nvim/init.vim
" or
<Space>r
```

### Finding keybindings:
```vim
" Use Telescope to search
<Space>fk

" Or check specific key
:map <key>
:verbose nmap <D-s>
```

### Troubleshooting:
```vim
:messages      " Show error messages
:checkhealth   " Check Neovim health
:PlugStatus    " Check plugin status
```

## GUI Client Detection

The config detects which GUI client is running:
- `exists('g:vimr')` - VimR detection
- `exists('g:neovide')` - Neovide detection

GUI-specific settings are wrapped in conditional blocks. Neovide has specific settings for opacity, cursor animation, and Cmd key mappings.

## File Type Settings

Language-specific indentation is configured via autocmds:
- Python: 4 spaces
- JavaScript/TypeScript: 2 spaces
- HTML/CSS: 2 spaces
- YAML: 2 spaces
- Markdown: wrapped, no textwidth limit

## Custom Functions

- **StripTrailingWhitespace()** - Automatically runs on `BufWritePre` to clean trailing whitespace
- **Return to last position** - `BufReadPost` autocmd returns cursor to last edit position

## Editing Guidelines

When modifying this configuration:
- Maintain the sectional structure with clear comment headers
- Add new plugins within the `plug#begin()` and `plug#end()` block
- Plugin configurations in Lua should go in the `lua << EOF` block
- GUI-specific keybindings go in the conditional blocks at the bottom
- Update CHEAT-SHEET.md when adding new keybindings
- which-key entries should be added to the `wk.add()` call for discoverability
