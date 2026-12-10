-- Ported from the previous config: everforest theme

return {
  {
    "sainnhe/everforest",
    lazy = true,
    init = function()
      vim.g.everforest_background = "medium"
      vim.g.everforest_enable_italic = 0
      vim.g.everforest_disable_italic_comment = 1
      -- Keep comments readable against the dark background.
      vim.g.everforest_colors_override = { grey1 = { "#9da9a0", "247" } }
    end,
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "everforest",
    },
  },
}
