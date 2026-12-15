-- Personal autocmds. LSP navigation and diagnostics use LazyVim's defaults.
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("user-lsp-attach", { clear = true }),
  callback = function(ev)
    -- Neovim 0.13 provides :lsp; older versions use nvim-lspconfig's command.
    local restart = vim.fn.exists(":lsp") == 2 and "lsp restart" or "LspRestart"
    vim.keymap.set("n", "<leader>rs", "<cmd>" .. restart .. "<cr>", {
      buffer = ev.buf,
      silent = true,
      desc = "Restart LSP",
    })
  end,
})
