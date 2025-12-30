-- /Users/sharat/Projects/nvim/lazy-config/lua/plugins/ui.lua
-- UI Enhancement Plugins

return {
  -- ============================================================================
  -- nvim-tree: File Explorer
  -- ============================================================================
  {
    "nvim-tree/nvim-tree.lua",
    dependencies = {
      "nvim-tree/nvim-web-devicons", -- File icons
    },
    cmd = { "NvimTreeToggle", "NvimTreeFocus" }, -- Lazy load on command
    keys = {
      { "<leader>e", "<cmd>NvimTreeToggle<cr>", desc = "File explorer" },
    },
    config = function()
      require("nvim-tree").setup({
        -- Use default settings, can be customized later
      })
    end,
  },

  -- ============================================================================
  -- lualine: Statusline
  -- ============================================================================
  {
    "nvim-lualine/lualine.nvim",
    dependencies = {
      "nvim-tree/nvim-web-devicons",
    },
    event = "VeryLazy", -- Load after startup for performance
    config = function()
      require("lualine").setup({
        options = {
          theme = "gruvbox",
          icons_enabled = false,
        },
      })
    end,
  },

  -- ============================================================================
  -- bufferline: Buffer/Tab line
  -- ============================================================================
  {
    "akinsho/bufferline.nvim",
    version = "*",
    dependencies = {
      "nvim-tree/nvim-web-devicons",
    },
    event = "VeryLazy", -- Load after startup for performance
    config = function()
      require("bufferline").setup({
        -- Use default settings, can be customized later
      })
    end,
  },
}
