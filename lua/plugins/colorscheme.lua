-- /Users/sharat/Projects/nvim/lazy-config/lua/plugins/colorscheme.lua
-- Colorscheme Plugin: Gruvbox

return {
  "morhetz/gruvbox",
  lazy = false,    -- Load immediately during startup
  priority = 1000, -- Load before all other plugins
  config = function()
    -- Apply colorscheme with fallback
    local status_ok, _ = pcall(vim.cmd, "colorscheme gruvbox")
    if not status_ok then
      vim.cmd("colorscheme desert")
      vim.notify("Gruvbox not found, using desert", vim.log.levels.WARN)
    end
  end,
}
