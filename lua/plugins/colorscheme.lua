-- /Users/sharat/Projects/nvim/lua/plugins/colorscheme.lua
-- Colorscheme Plugins with Switcher

-- ============================================================================
-- Pick your active theme here (change this to switch themes)
-- ============================================================================
local active_theme = "tokyonight" -- Options: gruvbox, tokyonight, catppuccin, nord, kanagawa

return {
  -- Gruvbox (warm, retro)
  {
    "morhetz/gruvbox",
    lazy = active_theme ~= "gruvbox",
    priority = 1000,
    config = function()
      if active_theme == "gruvbox" then
        vim.cmd("colorscheme gruvbox")
      end
    end,
  },

  -- Tokyo Night (modern, vibrant)
  {
    "folke/tokyonight.nvim",
    lazy = active_theme ~= "tokyonight",
    priority = 1000,
    opts = {
      style = "night", -- Options: storm, moon, night, day
    },
    config = function(_, opts)
      if active_theme == "tokyonight" then
        require("tokyonight").setup(opts)
        vim.cmd("colorscheme tokyonight")
      end
    end,
  },

  -- Catppuccin (pastel, elegant)
  {
    "catppuccin/nvim",
    name = "catppuccin",
    lazy = active_theme ~= "catppuccin",
    priority = 1000,
    opts = {
      flavour = "mocha", -- Options: latte, frappe, macchiato, mocha
    },
    config = function(_, opts)
      if active_theme == "catppuccin" then
        require("catppuccin").setup(opts)
        vim.cmd("colorscheme catppuccin")
      end
    end,
  },

  -- Nord (arctic, cool)
  {
    "nordtheme/vim",
    lazy = active_theme ~= "nord",
    priority = 1000,
    config = function()
      if active_theme == "nord" then
        vim.cmd("colorscheme nord")
      end
    end,
  },

  -- Kanagawa (Japanese-inspired, beautiful)
  {
    "rebelot/kanagawa.nvim",
    lazy = active_theme ~= "kanagawa",
    priority = 1000,
    opts = {
      theme = "wave", -- Options: wave, dragon, lotus
    },
    config = function(_, opts)
      if active_theme == "kanagawa" then
        require("kanagawa").setup(opts)
        vim.cmd("colorscheme kanagawa")
      end
    end,
  },
}
