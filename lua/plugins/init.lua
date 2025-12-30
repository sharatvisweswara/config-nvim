-- /Users/sharat/Projects/nvim/lazy-config/lua/plugins/init.lua
-- lazy.nvim Bootstrap and Plugin Loader

-- Bootstrap lazy.nvim if not installed
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", -- latest stable release
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- Load all plugin specifications
require("lazy").setup({
  -- Import plugin specs from separate files
  { import = "plugins.colorscheme" },
  { import = "plugins.ui" },
  { import = "plugins.editor" },
  { import = "plugins.markdown" },
  { import = "plugins.lsp" },
  { import = "plugins.completion" },
  { import = "plugins.treesitter" },
  { import = "plugins.noice" },
  { import = "plugins.snacks" },
}, {
  -- lazy.nvim configuration options
  checker = {
    enabled = true,    -- Automatically check for plugin updates
    notify = false,    -- Don't notify when updates are available
  },
  change_detection = {
    enabled = true,    -- Automatically reload when config changes
    notify = false,    -- Don't notify on config changes
  },
  performance = {
    rtp = {
      disabled_plugins = {
        "gzip",
        "matchit",
        "matchparen",
        "netrwPlugin",
        "tarPlugin",
        "tohtml",
        "tutor",
        "zipPlugin",
      },
    },
  },
})
