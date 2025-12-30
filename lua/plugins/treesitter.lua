-- /Users/sharat/Projects/nvim/lua/plugins/treesitter.lua
-- Tree-sitter Configuration

return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    event = { "BufReadPost", "BufNewFile" },
    cmd = { "TSUpdateSync", "TSUpdate", "TSInstall" },
    opts = {
        -- Install parsers for these languages
        ensure_installed = {
          "lua",
          "vim",
          "vimdoc",
          "python",
          "kotlin",
          "javascript",
          "typescript",
          "html",
          "css",
          "markdown",
          "markdown_inline",
          "json",
          "yaml",
          "bash",
        },

        -- Auto-install parsers when entering buffer
        auto_install = true,

        -- Enable syntax highlighting
        highlight = {
          enable = true,
          additional_vim_regex_highlighting = false, -- Disable old regex highlighting
        },

        -- Enable smart indentation
        indent = {
          enable = true,
        },

        -- Incremental selection (expand/shrink selection smartly)
        incremental_selection = {
          enable = true,
          keymaps = {
            init_selection = "<CR>",    -- Start selection
            node_incremental = "<CR>",   -- Expand selection
            scope_incremental = "<S-CR>", -- Expand to scope
            node_decremental = "<BS>",   -- Shrink selection
          },
        },
      },
  },
}
