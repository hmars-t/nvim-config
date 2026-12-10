-- Mason: mason/bin (pyright, ruff, tree-sitter, stylua, ...) in den nvim-PATH aufnehmen.
-- PATH = "prepend" ist auch in Mason v2 der Standard. Das fruehe Laden stellt
-- sicher, dass conform.nvim und nvim-treesitter die Tools rechtzeitig finden.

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
