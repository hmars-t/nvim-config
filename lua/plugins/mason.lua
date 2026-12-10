-- Mason: mason/bin (pyright, ruff, tree-sitter, stylua, ...) in den nvim-PATH aufnehmen.
-- Mason v2 macht das nicht mehr automatisch, aber conform.nvim (ruff format) &
-- nvim-treesitter erwarten die Tools im PATH.

return {
  {
    "mason-org/mason.nvim",
    opts = {
      PATH = "prepend",
    },
  },
}
