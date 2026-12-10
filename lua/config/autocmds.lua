-- Personal autocmds

-- LSP keymaps preserved from the previous config (muscle memory).
-- LazyVim provides its own set (gd, K, grn, gra, grr, ...); these add the old bindings back.
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("user-lsp-attach", { clear = true }),
  callback = function(ev)
    local opts = { buffer = ev.buf, silent = true }

    opts.desc = "Show LSP references"
    vim.keymap.set("n", "gr", function()
      Snacks.picker.lsp_references()
    end, opts)

    opts.desc = "Go to declaration"
    vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts)

    opts.desc = "Show LSP implementations"
    vim.keymap.set("n", "gi", function()
      Snacks.picker.lsp_implementations()
    end, opts)

    opts.desc = "Show LSP type definitions"
    vim.keymap.set("n", "gt", function()
      Snacks.picker.lsp_type_definitions()
    end, opts)

    opts.desc = "Smart rename"
    vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)

    opts.desc = "Code action"
    vim.keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, opts)

    opts.desc = "Buffer diagnostics"
    vim.keymap.set("n", "<leader>D", function()
      Snacks.picker.diagnostics_buffer()
    end, opts)

    opts.desc = "Line diagnostics"
    vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, opts)

    opts.desc = "Previous diagnostic"
    vim.keymap.set("n", "[d", function()
      vim.diagnostic.jump({ count = -1, float = true })
    end, opts)

    opts.desc = "Next diagnostic"
    vim.keymap.set("n", "]d", function()
      vim.diagnostic.jump({ count = 1, float = true })
    end, opts)

    opts.desc = "Restart LSP"
    vim.keymap.set("n", "<leader>rs", "<cmd>LspRestart<CR>", opts)
  end,
})
