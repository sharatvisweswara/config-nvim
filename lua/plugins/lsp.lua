-- LSP Configuration with Mason

return {
    -- Mason: Package manager for LSP servers, DAP servers, linters, formatters
    {
      "williamboman/mason.nvim",
      cmd = "Mason",
      keys = {
        { "<leader>cm", "<cmd>Mason<cr>", desc = "Mason" },
      },
      config = function()
        require("mason").setup({
          ui = {
            icons = {
              package_installed = "✓",
              package_pending = "➜",
              package_uninstalled = "✗"
            }
          }
        })

        -- Register with which-key
        local wk = require("which-key")
        wk.add({
          { "<leader>c", group = "Code" },
          { "<leader>cm", "<cmd>Mason<cr>", desc = "Mason" },
        })
      end,
    },

    -- Mason-lspconfig: Bridges mason.nvim with nvim-lspconfig
    {
      "williamboman/mason-lspconfig.nvim",
      dependencies = { "williamboman/mason.nvim" },
      config = function()
        require("mason-lspconfig").setup({
          -- Install these servers automatically
          ensure_installed = {
            "lua_ls",  -- Lua
            -- Add more servers as needed:
            -- "pyright",     -- Python
            -- "ts_server",   -- TypeScript/JavaScript
            -- "rust_analyzer", -- Rust
          },
        })
      end,
    },

    -- nvim-lspconfig: Configurations for Neovim LSP client
    {
      "neovim/nvim-lspconfig",
      event = { "BufReadPre", "BufNewFile" },
      dependencies = {
        "williamboman/mason-lspconfig.nvim",
      },
      config = function()
        -- Setup LSP servers installed via mason
        local lspconfig = require("lspconfig")

        -- Example: Lua LSP for Neovim config
        lspconfig.lua_ls.setup({
          settings = {
            Lua = {
              diagnostics = {
                globals = { "vim" },
              },
            },
          },
        })

        -- Add more server setups here as you install them
      end,
    },
}
