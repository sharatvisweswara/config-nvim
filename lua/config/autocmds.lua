-- /Users/sharat/Projects/nvim/lazy-config/lua/config/autocmds.lua
-- Autocommands and Custom Functions

local autocmd = vim.api.nvim_create_autocmd
local augroup = vim.api.nvim_create_augroup

-- ============================================================================
-- Custom Functions
-- ============================================================================

-- Strip trailing whitespace on save
local function strip_trailing_whitespace()
  local save = vim.fn.winsaveview()
  vim.cmd([[%s/\s\+$//e]])
  vim.fn.winrestview(save)
end

-- ============================================================================
-- Autocommands
-- ============================================================================

-- Strip trailing whitespace before writing any file
autocmd("BufWritePre", {
  pattern = "*",
  callback = strip_trailing_whitespace,
  desc = "Strip trailing whitespace on save",
})

-- Return to last edit position when opening files
autocmd("BufReadPost", {
  pattern = "*",
  callback = function()
    local line = vim.fn.line("'\"")
    if line > 0 and line <= vim.fn.line("$") then
      vim.cmd('normal! g`"')
    end
  end,
  desc = "Return to last edit position",
})

-- ============================================================================
-- File Type Specific Settings
-- ============================================================================

local filetype_group = augroup("FiletypeSettings", { clear = true })

-- Python
autocmd("FileType", {
  pattern = "python",
  group = filetype_group,
  callback = function()
    vim.opt_local.expandtab = true
    vim.opt_local.shiftwidth = 4
    vim.opt_local.tabstop = 4
  end,
})

-- JavaScript/TypeScript
autocmd("FileType", {
  pattern = { "javascript", "typescript" },
  group = filetype_group,
  callback = function()
    vim.opt_local.expandtab = true
    vim.opt_local.shiftwidth = 2
    vim.opt_local.tabstop = 2
  end,
})

-- HTML/CSS
autocmd("FileType", {
  pattern = { "html", "css" },
  group = filetype_group,
  callback = function()
    vim.opt_local.expandtab = true
    vim.opt_local.shiftwidth = 2
    vim.opt_local.tabstop = 2
  end,
})

-- YAML
autocmd("FileType", {
  pattern = "yaml",
  group = filetype_group,
  callback = function()
    vim.opt_local.expandtab = true
    vim.opt_local.shiftwidth = 2
    vim.opt_local.tabstop = 2
  end,
})

-- Markdown
autocmd("FileType", {
  pattern = "markdown",
  group = filetype_group,
  callback = function()
    vim.opt_local.wrap = true
    vim.opt_local.linebreak = true
    vim.opt_local.textwidth = 0
  end,
})

-- Force-kill kotlin-language-server on exit (JVM process often ignores shutdown)
autocmd("VimLeavePre", {
  pattern = "*",
  callback = function()
    vim.fn.jobstart("pkill -f kotlin-language-server", { detach = true })
  end,
  desc = "Kill lingering kotlin-language-server processes on exit",
})

-- Lua
-- Set Lua files to use 2-space indentation
autocmd("FileType", {
  pattern = "lua",
  group = filetype_group,
  callback = function()
    vim.opt_local.expandtab = true
    vim.opt_local.shiftwidth = 2
    vim.opt_local.tabstop = 2
  end,
})

