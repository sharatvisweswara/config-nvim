-- /Users/sharat/Projects/nvim/lua/plugins/snacks.lua
-- Snacks.nvim - Collection of useful utilities

return {
  {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    opts = {
      -- Enable features you want (each is optional)

      -- Bigfile: Disable features for very large files
      bigfile = { enabled = true },

      -- Indent guides: Show indent lines
      indent = {
        enabled = true,
        animate = {
          enabled = false, -- Disable animation for performance
        },
      },

      -- Quickfile: Faster file loading
      quickfile = { enabled = true },

      -- Scroll: Smooth scrolling animations
      scroll = {
        enabled = true,
        animate = {
          duration = { step = 15, total = 250 },
          easing = "linear",
        },
      },

      -- Words: Highlight word under cursor
      words = {
        enabled = true,
        debounce = 200,
      },

      -- Git: Git signs in gutter (shows changes)
      git = {
        enabled = true,
      },

      -- Dashboard: Startup screen (optional - disable if you don't want it)
      dashboard = {
        enabled = false, -- Set to true if you want a startup screen
        sections = {
          { section = "header" },
          { section = "keys", gap = 1, padding = 1 },
          { section = "startup" },
        },
      },

      -- Statuscolumn: Better line number column
      statuscolumn = { enabled = false }, -- Keep simple for now

      -- Terminal: Better terminal integration
      terminal = { enabled = true },
    },
    keys = {
      -- Terminal toggle
      { "<leader>t", function() Snacks.terminal() end, desc = "Toggle Terminal" },

      -- Git blame line
      { "<leader>gb", function() Snacks.git.blame_line() end, desc = "Git Blame Line" },

      -- Lazy git (if you have lazygit installed)
      { "<leader>gg", function() Snacks.lazygit() end, desc = "Lazygit" },

      -- Git browse (open in browser)
      { "<leader>gB", function() Snacks.gitbrowse() end, desc = "Git Browse" },
    },
    init = function()
      -- Setup some nice autocmds
      vim.api.nvim_create_autocmd("User", {
        pattern = "VeryLazy",
        callback = function()
          -- Setup which-key integration
          local wk = require("which-key")
          wk.add({
            { "<leader>g", group = "Git" },
            { "<leader>gb", desc = "Blame Line" },
            { "<leader>gB", desc = "Browse" },
            { "<leader>gg", desc = "Lazygit" },
            { "<leader>t", desc = "Terminal" },
          })
        end,
      })
    end,
  },
}
