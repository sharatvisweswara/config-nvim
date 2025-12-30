-- /Users/sharat/Projects/nvim/lazy-config/init.lua
-- Neovim Configuration Entry Point (lazy.nvim)

-- Set leader key BEFORE loading plugins
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Load core configuration
require("config")

-- Bootstrap and load plugins
require("plugins")
