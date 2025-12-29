" =============================================================================
" Neovim Configuration (VimR) - Based on Vim Setup
" =============================================================================

" -----------------------------------------------------------------------------
" General Settings
" -----------------------------------------------------------------------------
set nocompatible              " Use Vim settings rather than Vi (implicit in Neovim)
filetype plugin indent on     " Enable file type detection and plugins
syntax enable                 " Enable syntax highlighting


" -----------------------------------------------------------------------------
" Plugin Manager Setup
" -----------------------------------------------------------------------------
call plug#begin('~/.local/share/nvim/plugged')

" Colorscheme
Plug 'morhetz/gruvbox'

" Markdown preview with custom CSS support
Plug 'iamcco/markdown-preview.nvim', { 'do': 'cd app && npx --yes yarn install' }

" === Discoverability plugins ===
Plug 'folke/which-key.nvim'
Plug 'nvim-lua/plenary.nvim'
Plug 'nvim-telescope/telescope.nvim', { 'tag': '0.1.8' }

" === Optional UI plugins (uncomment to enable) ===
Plug 'nvim-tree/nvim-tree.lua'
Plug 'nvim-tree/nvim-web-devicons'
Plug 'nvim-lualine/lualine.nvim'
Plug 'akinsho/bufferline.nvim', { 'tag': '*' }

" === GitHub Copilot ===
Plug 'github/copilot.vim'

call plug#end()

" -----------------------------------------------------------------------------
" Plugin Configuration (Lua)
" -----------------------------------------------------------------------------
lua << EOF
-- which-key setup
require("which-key").setup({
  preset = "modern",
  delay = 500,
  icons = { mappings = false },
})

local wk = require("which-key")
wk.add({
  { "<leader>w", "<cmd>w!<cr>", desc = "Save file" },
  { "<leader>q", "<cmd>q<cr>", desc = "Quit" },
  { "<leader>r", "<cmd>source ~/.config/nvim/init.vim<cr>", desc = "Reload config" },
  { "<leader>/", "<cmd>nohlsearch<cr>", desc = "Clear search" },
  { "<leader>f", group = "Find" },
  { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Files" },
  { "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Grep" },
  { "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Buffers" },
  { "<leader>fh", "<cmd>Telescope help_tags<cr>", desc = "Help" },
  { "<leader>fk", "<cmd>Telescope keymaps<cr>", desc = "Keymaps" },
  { "<leader>fc", "<cmd>Telescope commands<cr>", desc = "Commands" },
  { "<leader>m", group = "Markdown" },
  { "<leader>mp", "<cmd>MarkdownPreview<cr>", desc = "Preview" },
  { "<leader>ms", "<cmd>MarkdownPreviewStop<cr>", desc = "Stop" },
  { "<leader>mt", "<cmd>MarkdownPreviewToggle<cr>", desc = "Toggle" },
  -- Uncomment if you enable nvim-tree:
  { "<leader>e", "<cmd>NvimTreeToggle<cr>", desc = "File explorer" },
})

-- Optional: nvim-tree setup (uncomment if you uncommented the Plug line above)
require("nvim-tree").setup()

-- Optional: lualine setup (uncomment if you uncommented the Plug line above)
require('lualine').setup({
  options = {
    theme = 'gruvbox',
    icons_enabled = false,
  }
})

-- Optional: bufferline setup (uncomment if you uncommented the Plug line above)
require("bufferline").setup()
EOF

" -----------------------------------------------------------------------------
" Markdown Preview Settings
" -----------------------------------------------------------------------------
" Theme: 'dark' or 'light'
let g:mkdp_theme = 'dark'

" Custom CSS files (absolute paths)
let g:mkdp_markdown_css = expand('~/.config/nvim/markdown-custom.css')
let g:mkdp_highlight_css = expand('~/.config/nvim/markdown-highlight.css')

" Auto-start preview when entering markdown files
let g:mkdp_auto_start = 0

" Auto-close preview when leaving markdown buffer
let g:mkdp_auto_close = 1

" Refresh on save (0 = live refresh as you type)
let g:mkdp_refresh_slow = 0

" Preview page title
let g:mkdp_page_title = '${name}'

" Key mappings for markdown preview
autocmd FileType markdown nnoremap <buffer> <leader>mp :MarkdownPreview<CR>
autocmd FileType markdown nnoremap <buffer> <leader>ms :MarkdownPreviewStop<CR>
autocmd FileType markdown nnoremap <buffer> <leader>mt :MarkdownPreviewToggle<CR>

" -----------------------------------------------------------------------------
" GUI-Specific Settings
" -----------------------------------------------------------------------------

" VimR (macOS native GUI)
if exists('g:vimr')
    " Font settings for VimR
    set guifont=FiraCodeNFM-Reg:h24

    " VimR handles window sizing differently, but you can set it:
    " set lines=80 columns=120
endif


" Neovide (cross-platform, written in Rust)
if exists('g:neovide')
    " Font settings - Use the full font family name
    set guifont=FiraCode\ Nerd\ Font\ Mono:h24

    " Neovide-specific settings
    let g:neovide_opacity = 0.95  " Changed from transparency (deprecated)
    let g:neovide_refresh_rate = 60
    let g:neovide_cursor_animation_length = 0.13
    let g:neovide_cursor_trail_size = 0.8
    let g:neovide_cursor_vfx_mode = "torpedo"
        " or torpedo, pixiedust, sonicboom, ripple, wireframe
    let g:neovide_remember_window_size = v:true

    " Neovide padding
    let g:neovide_padding_top = 0
    let g:neovide_padding_bottom = 0
    let g:neovide_padding_right = 0
    let g:neovide_padding_left = 0
endif

" Neovim doesn't need macmeta setting - it handles Meta key properly by default

" -----------------------------------------------------------------------------
" Theme Configuration
" -----------------------------------------------------------------------------
set background=dark
try
    colorscheme gruvbox
    " colorscheme solarized
catch
    " Fallback if gruvbox isn't installed
    colorscheme desert
endtry

" -----------------------------------------------------------------------------
" Editor Appearance
" -----------------------------------------------------------------------------
set number                  " Show line numbers
"set relativenumber         " Show relative line numbers
set cursorline              " Highlight current line
set showcmd                 " Show command in status line
set showmode                " Show current mode
set ruler                   " Show cursor position
set laststatus=2            " Always show status line
set wildmenu                " Visual autocomplete for command menu
set showmatch               " Highlight matching brackets

" -----------------------------------------------------------------------------
" Indentation and Formatting
" -----------------------------------------------------------------------------
set expandtab              " Use spaces instead of tabs
set tabstop=4              " Number of visual spaces per TAB
set softtabstop=4          " Number of spaces in tab when editing
set shiftwidth=4           " Number of spaces for autoindent
set autoindent             " Copy indent from current line
set smartindent            " Smart autoindenting on new lines
set wrap                   " Wrap long lines
set linebreak              " Break lines at word boundaries
set textwidth=80           " Maximum line width (0 to disable)

" -----------------------------------------------------------------------------
" Search Settings
" -----------------------------------------------------------------------------
set hlsearch               " Highlight search results
set incsearch              " Incremental search
set ignorecase             " Case insensitive search
set smartcase              " Case sensitive if uppercase present
set magic                  " Enable regular expressions

" Clear search highlighting with Space+/
nnoremap <leader>/ :nohlsearch<CR>

" -----------------------------------------------------------------------------
" Performance and Behavior
" -----------------------------------------------------------------------------
" Neovim is fast by default, ttyfast/lazyredraw less critical
set backspace=indent,eol,start  " Backspace works as expected
set encoding=utf-8              " UTF-8 encoding
set fileencoding=utf-8
set hidden                      " Allow hidden buffers
set history=1000                " More command history
set undolevels=1000             " More undo levels
set autoread                    " Auto-reload changed files
set mouse=a                     " Enable mouse support

" -----------------------------------------------------------------------------
" Backup and Swap Files
" -----------------------------------------------------------------------------
set nobackup              " Don't create backup files
set nowritebackup
set noswapfile            " Don't create swap files

" -----------------------------------------------------------------------------
" Key Mappings
" -----------------------------------------------------------------------------
" Set leader key to Space
let mapleader = " "

" Reload config
nnoremap <leader>r :source ~/.config/nvim/init.vim<CR>:echo "Config reloaded!"<CR>

" Fast saving
nnoremap <leader>w :w!<CR>

" Fast quitting
nnoremap <leader>q :q<CR>

" Move between windows with Ctrl + arrow keys
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l

" Move lines up and down
nnoremap <A-j> :m .+1<CR>==
nnoremap <A-k> :m .-2<CR>==
vnoremap <A-j> :m '>+1<CR>gv=gv
vnoremap <A-k> :m '<-2<CR>gv=gv

" Better indentation in visual mode
vnoremap < <gv
vnoremap > >gv

" Copy/Paste with Cmd-C/V for NeoVide
if exists('g:neovide')
    " Copy
    nnoremap <D-c> "+y
    vnoremap <D-c> "+y
    inoremap <D-c> <Esc>"+yi

    " Paste (with paste mode to prevent indentation issues)
    nnoremap <D-v> :set paste<CR>"+p:set nopaste<CR>
    inoremap <D-v> <Esc>:set paste<CR>"+p:set nopaste<CR>a
    cnoremap <D-v> <C-r>+
endif

" Common GUI keybindings
if exists('g:vimr') || exists('g:neovide')
    " Cmd-S for save in all GUIs
    nnoremap <D-s> :w<CR>
    inoremap <D-s> <Esc>:w<CR>

    " Cmd-W for close in all GUIs
    nnoremap <D-w> :bd<CR>
    inoremap <D-w> <Esc>:bd<CR>

    " Cmd-[] for buffer nav
    nnoremap <D-[> :bp<CR>
    inoremap <D-[> <Esc>:bp<CR>
    nnoremap <D-]> :bn<CR>
    inoremap <D-]> <Esc>:bn<CR>

    " Cmd-Z for undo
    nnoremap <D-z> :undo<CR>
    inoremap <D-z> <Esc>:undo<CR>

    " Cmd-Shift-Z for redo
    nnoremap <D-S-z> :redo<CR>
    inoremap <D-S-z> <Esc>:redo<CR>

    " Cmd-A for select all
    nnoremap <D-a> ggVG
    inoremap <D-a> <Esc>ggVG

endif

" -----------------------------------------------------------------------------
" File Type Specific Settings
" -----------------------------------------------------------------------------
" Python
autocmd FileType python setlocal expandtab shiftwidth=4 tabstop=4

" JavaScript/TypeScript
autocmd FileType javascript,typescript setlocal expandtab shiftwidth=2 tabstop=2

" HTML/CSS
autocmd FileType html,css setlocal expandtab shiftwidth=2 tabstop=2

" YAML
autocmd FileType yaml setlocal expandtab shiftwidth=2 tabstop=2

" Markdown
autocmd FileType markdown setlocal wrap linebreak textwidth=0

" -----------------------------------------------------------------------------
" Custom Functions
" -----------------------------------------------------------------------------
" Strip trailing whitespace on save
function! StripTrailingWhitespace()
    let l:save = winsaveview()
    %s/\s\+$//e
    call winrestview(l:save)
endfunction
autocmd BufWritePre * call StripTrailingWhitespace()

" -----------------------------------------------------------------------------
" Final Settings
" -----------------------------------------------------------------------------
" Return to last edit position when opening files
autocmd BufReadPost *
    \ if line("'\"") > 0 && line("'\"") <= line("$") |
    \   exe "normal! g`\"" |
    \ endif
