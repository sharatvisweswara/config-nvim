-- /Users/sharat/Projects/nvim/lazy-config/lua/config/options.lua
-- General Neovim Settings

local opt = vim.opt
local g = vim.g

-- ============================================================================
-- Editor Appearance
-- ============================================================================
opt.number = true              -- Show line numbers
opt.cursorline = true          -- Highlight current line
opt.showcmd = true             -- Show command in status line
opt.showmode = true            -- Show current mode
opt.ruler = true               -- Show cursor position
opt.laststatus = 2             -- Always show status line
opt.wildmenu = true            -- Visual autocomplete for command menu
opt.showmatch = true           -- Highlight matching brackets

-- ============================================================================
-- Indentation and Formatting
-- ============================================================================
opt.expandtab = true           -- Use spaces instead of tabs
opt.tabstop = 4                -- Number of visual spaces per TAB
opt.softtabstop = 4            -- Number of spaces in tab when editing
opt.shiftwidth = 4             -- Number of spaces for autoindent
opt.autoindent = true          -- Copy indent from current line
opt.smartindent = true         -- Smart autoindenting on new lines
opt.wrap = true                -- Wrap long lines
opt.linebreak = true           -- Break lines at word boundaries
opt.textwidth = 80             -- Maximum line width

-- ============================================================================
-- Search Settings
-- ============================================================================
opt.hlsearch = true            -- Highlight search results
opt.incsearch = true           -- Incremental search
opt.ignorecase = true          -- Case insensitive search
opt.smartcase = true           -- Case sensitive if uppercase present
opt.magic = true               -- Enable regular expressions

-- ============================================================================
-- Performance and Behavior
-- ============================================================================
opt.backspace = { "indent", "eol", "start" }  -- Backspace works as expected
opt.encoding = "utf-8"         -- UTF-8 encoding
opt.fileencoding = "utf-8"
opt.hidden = true              -- Allow hidden buffers
opt.history = 1000             -- More command history
opt.undolevels = 1000          -- More undo levels
opt.autoread = true            -- Auto-reload changed files
opt.mouse = "a"                -- Enable mouse support

-- ============================================================================
-- Backup and Swap Files
-- ============================================================================
opt.backup = false             -- Don't create backup files
opt.writebackup = false
opt.swapfile = false           -- Don't create swap files

-- ============================================================================
-- Theme Configuration
-- ============================================================================
opt.background = "dark"
opt.termguicolors = true       -- Enable 24-bit RGB colors

-- ============================================================================
-- GUI-Specific Settings
-- ============================================================================

-- VimR (macOS native GUI)
if g.vimr then
  opt.guifont = "FiraCodeNFM-Reg:h24"
end

-- Neovide (cross-platform, written in Rust)
if g.neovide then
  opt.guifont = "FiraCode Nerd Font Mono:h24"

  -- Neovide-specific settings
  g.neovide_opacity = 0.95
  g.neovide_refresh_rate = 60
  g.neovide_cursor_animation_length = 0.13
  g.neovide_cursor_trail_size = 0.8
  g.neovide_cursor_vfx_mode = "torpedo"  -- or pixiedust, sonicboom, ripple, wireframe
  g.neovide_remember_window_size = true

  -- Neovide padding
  g.neovide_padding_top = 0
  g.neovide_padding_bottom = 0
  g.neovide_padding_right = 0
  g.neovide_padding_left = 0
end
