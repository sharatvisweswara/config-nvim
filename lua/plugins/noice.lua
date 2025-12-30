-- /Users/sharat/Projects/nvim/lua/plugins/noice.lua
-- UI Enhancement with noice.nvim

return {
  -- nvim-notify: Notification manager (required by noice)
  {
    "rcarriga/nvim-notify",
    opts = {
      timeout = 3000,
      max_height = function()
        return math.floor(vim.o.lines * 0.75)
      end,
      max_width = function()
        return math.floor(vim.o.columns * 0.75)
      end,
      render = "compact", -- or "default", "minimal", "simple"
      stages = "fade",    -- Animation style
    },
  },

  -- nui.nvim: UI component library (required by noice)
  {
    "MunifTanjim/nui.nvim",
  },

  -- noice.nvim: Better UI for messages, cmdline, and popups
  {
    "folke/noice.nvim",
    event = "VeryLazy",
    dependencies = {
      "MunifTanjim/nui.nvim",
      "rcarriga/nvim-notify",
    },
    opts = {
      lsp = {
        -- Override markdown rendering so LSP hover uses Treesitter
        override = {
          ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
          ["vim.lsp.util.stylize_markdown"] = true,
          ["cmp.entry.get_documentation"] = true,
        },
        -- Show signature help automatically
        signature = {
          enabled = true,
          auto_open = {
            enabled = true,
            trigger = true,
            luasnip = true,
            throttle = 50,
          },
        },
        -- Show LSP progress messages
        progress = {
          enabled = true,
        },
        -- Show hover documentation
        hover = {
          enabled = true,
        },
      },
      -- Presets for easier configuration
      presets = {
        bottom_search = true,        -- Classic bottom search
        command_palette = true,       -- Position cmdline and popupmenu together
        long_message_to_split = true, -- Long messages in split
        inc_rename = false,           -- Enables input dialog for inc-rename.nvim
        lsp_doc_border = false,       -- Add border to hover/signature help
      },
      -- Configure message routing
      routes = {
        {
          filter = {
            event = "msg_show",
            kind = "",
            find = "written",
          },
          opts = { skip = true }, -- Skip "written" messages
        },
      },
    },
    keys = {
      { "<leader>sn", "<cmd>Noice<cr>", desc = "Noice Messages" },
      { "<leader>sl", "<cmd>Noice last<cr>", desc = "Noice Last Message" },
      { "<leader>sh", "<cmd>Noice history<cr>", desc = "Noice History" },
    },
    config = function(_, opts)
      require("noice").setup(opts)

      -- Register with which-key
      local wk = require("which-key")
      wk.add({
        { "<leader>s", group = "Search/Show" },
        { "<leader>sn", "<cmd>Noice<cr>", desc = "Noice Messages" },
        { "<leader>sl", "<cmd>Noice last<cr>", desc = "Last Message" },
        { "<leader>sh", "<cmd>Noice history<cr>", desc = "Message History" },
      })
    end,
  },
}
