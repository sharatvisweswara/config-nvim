-- /Users/sharat/Projects/nvim/lazy-config/lua/plugins/editor.lua
-- Editor Enhancement Plugins

return {
  -- ============================================================================
  -- which-key: Keybinding Discovery
  -- ============================================================================
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    config = function()
      local wk = require("which-key")

      wk.setup({
        preset = "modern",
        delay = 500,
        icons = { mappings = false },
      })

      -- Register keymaps with descriptions
      wk.add({
        -- Already defined in config/keymaps.lua, but register for which-key display
        { "<leader>w", "<cmd>w!<cr>", desc = "Save file" },
        { "<leader>q", "<cmd>q<cr>", desc = "Quit" },
        { "<leader>r", desc = "Reload config" },
        { "<leader>/", "<cmd>nohlsearch<cr>", desc = "Clear search" },

        -- Find group (Telescope)
        { "<leader>f", group = "Find" },
        { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Files" },
        { "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Grep" },
        { "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Buffers" },
        { "<leader>fh", "<cmd>Telescope help_tags<cr>", desc = "Help" },
        { "<leader>fk", "<cmd>Telescope keymaps<cr>", desc = "Keymaps" },
        { "<leader>fc", "<cmd>Telescope commands<cr>", desc = "Commands" },

        -- File explorer (nvim-tree)
        { "<leader>e", "<cmd>NvimTreeToggle<cr>", desc = "File explorer" },

        -- Markdown group (defined in plugins/markdown.lua)
        { "<leader>m", group = "Markdown" },
      })
    end,
  },

  -- ============================================================================
  -- Telescope: Fuzzy Finder
  -- ============================================================================
  {
    "nvim-telescope/telescope.nvim",
    branch = "master", -- Use latest instead of pinned version
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
    cmd = "Telescope", -- Lazy load on Telescope command
    keys = {
      { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Find files" },
      { "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Live grep" },
      { "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Find buffers" },
      { "<leader>fh", "<cmd>Telescope help_tags<cr>", desc = "Help tags" },
      { "<leader>fk", "<cmd>Telescope keymaps<cr>", desc = "Keymaps" },
      { "<leader>fc", "<cmd>Telescope commands<cr>", desc = "Commands" },
    },
    config = function()
      require("telescope").setup({
        -- Use default settings, can be customized later
      })
    end,
  },

  -- ============================================================================
  -- diffview.nvim: Git diff and merge tool
  -- ============================================================================
  {
    "sindrets/diffview.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewToggleFiles", "DiffviewFocusFiles", "DiffviewFileHistory" },
    keys = {
      { "<leader>gd", "<cmd>DiffviewOpen<cr>", desc = "Diff view" },
      { "<leader>gh", "<cmd>DiffviewFileHistory %<cr>", desc = "File history" },
      { "<leader>gH", "<cmd>DiffviewFileHistory<cr>", desc = "Repo history" },
      { "<leader>gc", "<cmd>DiffviewClose<cr>", desc = "Close diff view" },
    },
    config = function()
      require("diffview").setup()
    end,
  },

  -- ============================================================================
  -- GitHub Copilot
  -- ============================================================================
  {
    "github/copilot.vim",
    event = "InsertEnter", -- Only load when entering insert mode
    config = function()
      -- Copilot uses VimScript configuration
      -- Default settings are fine, can be customized later
    end,
  },
}
