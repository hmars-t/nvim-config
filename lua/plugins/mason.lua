-- Mason: mason/bin (pyright, ruff, tree-sitter, stylua, ...) in den nvim-PATH aufnehmen.
-- Mason v2 macht das nicht mehr automatisch, aber conform.nvim (ruff format) &
-- nvim-treesitter erwarten die Tools im PATH.

return {
  {
    "mason-org/mason.nvim",
    -- Früher laden (statt erst beim ersten :Mason-Befehl/LSP-Start),
    -- damit mason/bin (tree-sitter, stylua, shfmt, ...) direkt im PATH liegt.
    event = "VeryLazy",
    opts = {
      PATH = "prepend",
    },
  },
}
