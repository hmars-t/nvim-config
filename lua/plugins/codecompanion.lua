-- KI-Agent im Editor: codecompanion.nvim mit OpenCode als ACP-Agent.
-- Nutzt die bestehende OpenCode-Installation und -Authentifizierung
-- (Modell/Konfiguration aus ~/.config/opencode/opencode.json).

return {
  {
    "olimorris/codecompanion.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
    cmd = { "CodeCompanion", "CodeCompanionChat", "CodeCompanionActions" },
    keys = {
      { "<leader>ac", "<cmd>CodeCompanionChat Toggle<cr>", desc = "AI Chat (OpenCode)" },
      { "<leader>aa", "<cmd>CodeCompanionActions<cr>", desc = "AI Action Palette" },
      { "<leader>ai", "<cmd>CodeCompanion<cr>", desc = "AI Inline Prompt" },
      { "<leader>ai", ":CodeCompanion<cr>", mode = "v", desc = "AI Prompt on selection" },
    },
    opts = {
      -- OpenCode als Agent für jeden Chat (Agent Client Protocol)
      interactions = {
        chat = {
          adapter = "opencode",
        },
      },
    },
  },
}
