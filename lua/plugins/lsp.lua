-- LSP Configuration with Mason

return {
    -- Mason: Package manager for LSP servers, DAP servers, linters, formatters
    {
      "williamboman/mason.nvim",
      cmd = "Mason",
      event = { "BufReadPre", "BufNewFile" },  -- Load with files so it's ready for mason-lspconfig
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
      dependencies = {
        "williamboman/mason.nvim",
        "neovim/nvim-lspconfig",
      },
      event = { "BufReadPre", "BufNewFile" },
      config = function()
        -- Configure lua_ls before mason-lspconfig setup
        vim.lsp.config('lua_ls', {
          settings = {
            Lua = {
              diagnostics = {
                globals = { "vim" },
              },
            },
          },
        })

        -- Setup mason-lspconfig with auto-enable (automatically enables installed servers)
        require("mason-lspconfig").setup({
          ensure_installed = {
            "lua_ls",
            "pyright",
          },
          -- kotlin_language_server excluded: starts automatically via automatic_enable
          -- and the JVM process frequently survives nvim exit at 600% CPU.
          -- Install via :Mason and start manually with :LspStart kotlin_language_server.
          automatic_enable = true,
        })
      end,
    },
    -- nvim-lspconfig: Configurations for Neovim LSP client
    {
      "neovim/nvim-lspconfig",
    },
}
