-- /Users/sharat/Projects/nvim/lazy-config/lua/plugins/markdown.lua
-- Markdown Preview Plugin

return {
  "iamcco/markdown-preview.nvim",
  ft = "markdown", -- Only load for markdown files
  build = "cd app && npx --yes yarn install",
  keys = {
    { "<leader>mp", "<cmd>MarkdownPreview<cr>", desc = "Markdown preview", ft = "markdown" },
    { "<leader>ms", "<cmd>MarkdownPreviewStop<cr>", desc = "Stop preview", ft = "markdown" },
    { "<leader>mt", "<cmd>MarkdownPreviewToggle<cr>", desc = "Toggle preview", ft = "markdown" },
  },
  config = function()
    -- Register keymaps with which-key
    local wk = require("which-key")
    wk.add({
      { "<leader>m", group = "Markdown" },
      { "<leader>mp", "<cmd>MarkdownPreview<cr>", desc = "Preview" },
      { "<leader>ms", "<cmd>MarkdownPreviewStop<cr>", desc = "Stop" },
      { "<leader>mt", "<cmd>MarkdownPreviewToggle<cr>", desc = "Toggle" },
    })

    -- Markdown preview settings
    vim.g.mkdp_theme = "dark"

    -- Custom CSS files (absolute paths)
    vim.g.mkdp_markdown_css = vim.fn.expand("~/.config/nvim/markdown-custom.css")
    vim.g.mkdp_highlight_css = vim.fn.expand("~/.config/nvim/markdown-highlight.css")

    -- Auto-start and auto-close settings
    vim.g.mkdp_auto_start = 0
    vim.g.mkdp_auto_close = 1
    vim.g.mkdp_refresh_slow = 0
    vim.g.mkdp_page_title = "${name}"
  end,
}
