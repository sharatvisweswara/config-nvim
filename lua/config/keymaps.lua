-- /Users/sharat/Projects/nvim/lazy-config/lua/config/keymaps.lua
-- Global Key Mappings

local keymap = vim.keymap.set
local opts = { noremap = true, silent = true }

-- ============================================================================
-- General Keymaps
-- ============================================================================

-- Reload config and sync plugins
keymap("n", "<leader>r", function()
  vim.cmd("source " .. vim.fn.stdpath("config") .. "/init.lua")
  vim.notify("Config reloaded! Syncing plugins...", vim.log.levels.INFO)
  vim.cmd("Lazy sync")
end, { desc = "Reload config" })

-- Fast saving
keymap("n", "<leader>w", ":w!<CR>", { desc = "Save file" })

-- Fast quitting
keymap("n", "<leader>q", ":q<CR>", { desc = "Quit" })

-- Clear search highlighting
keymap("n", "<leader>/", ":nohlsearch<CR>", { desc = "Clear search" })

-- ============================================================================
-- Window Navigation
-- ============================================================================

-- Move between windows with Ctrl + hjkl
keymap("n", "<C-h>", "<C-w>h", opts)
keymap("n", "<C-j>", "<C-w>j", opts)
keymap("n", "<C-k>", "<C-w>k", opts)
keymap("n", "<C-l>", "<C-w>l", opts)

-- ============================================================================
-- Line Movement
-- ============================================================================

-- Move lines up and down with Alt-j/k
keymap("n", "<A-j>", ":m .+1<CR>==", opts)
keymap("n", "<A-k>", ":m .-2<CR>==", opts)
keymap("v", "<A-j>", ":m '>+1<CR>gv=gv", opts)
keymap("v", "<A-k>", ":m '<-2<CR>gv=gv", opts)

-- ============================================================================
-- Visual Mode Indentation
-- ============================================================================

-- Better indentation in visual mode
keymap("v", "<", "<gv", opts)
keymap("v", ">", ">gv", opts)

-- ============================================================================
-- GUI-Specific Keymaps (Neovide)
-- ============================================================================

if vim.g.neovide then
  -- Copy with Cmd-C
  keymap("n", "<D-c>", '"+y', opts)
  keymap("v", "<D-c>", '"+y', opts)
  keymap("i", "<D-c>", '<Esc>"+yi', opts)

  -- Paste with Cmd-V (with paste mode to prevent indentation issues)
  keymap("n", "<D-v>", function()
    vim.opt.paste = true
    vim.cmd('normal! "+p')
    vim.opt.paste = false
  end, opts)
  keymap("i", "<D-v>", function()
    vim.opt.paste = true
    vim.cmd('normal! "+p')
    vim.opt.paste = false
    vim.cmd("startinsert")
  end, opts)
  keymap("c", "<D-v>", "<C-r>+", { noremap = true })
end

-- ============================================================================
-- Common GUI Keybindings (VimR and Neovide)
-- ============================================================================

if vim.g.vimr or vim.g.neovide then
  -- Cmd-S for save
  keymap("n", "<D-s>", ":w<CR>", opts)
  keymap("i", "<D-s>", "<Esc>:w<CR>", opts)

  -- Cmd-W for close buffer
  keymap("n", "<D-w>", ":bd<CR>", opts)
  keymap("i", "<D-w>", "<Esc>:bd<CR>", opts)

  -- Cmd-[ and Cmd-] for buffer navigation
  keymap("n", "<D-[>", ":bp<CR>", opts)
  keymap("i", "<D-[>", "<Esc>:bp<CR>", opts)
  keymap("n", "<D-]>", ":bn<CR>", opts)
  keymap("i", "<D-]>", "<Esc>:bn<CR>", opts)

  -- Cmd-Z for undo
  keymap("n", "<D-z>", ":undo<CR>", opts)
  keymap("i", "<D-z>", "<Esc>:undo<CR>", opts)

  -- Cmd-Shift-Z for redo
  keymap("n", "<D-S-z>", ":redo<CR>", opts)
  keymap("i", "<D-S-z>", "<Esc>:redo<CR>", opts)

  -- Cmd-A for select all
  keymap("n", "<D-a>", "ggVG", opts)
  keymap("i", "<D-a>", "<Esc>ggVG", opts)
end
