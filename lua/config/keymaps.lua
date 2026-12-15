-- Personal keymaps (in addition to the LazyVim defaults)
-- Default keymaps: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua

local keymap = vim.keymap
local tmux = require("config.tmux")

-- General
-- Allow semicolon to trigger the same mappings as the Space leader.
keymap.set({ "n", "x", "o" }, ";", "<Space>", { remap = true, desc = "Alternative leader" })
-- Keep LazyVim's window, session and notification prefixes available.
-- Ctrl+S saves; Esc clears search highlighting; :q closes a window.
keymap.set("n", "<C-a>", "gg<S-v>G", { desc = "Select all" })

-- Window navigation (falls back to tmux panes when no vim window in that direction)
for key, direction in pairs({ h = "left", j = "down", k = "up", l = "right" }) do
  keymap.set("n", "<C-" .. key .. ">", function()
    local window = vim.api.nvim_get_current_win()
    vim.cmd.wincmd(key)
    if vim.api.nvim_get_current_win() == window then
      tmux.focus(direction)
    end
  end, { desc = "Go to " .. direction .. " window or tmux pane" })
end

-- tmux terminal integration
if tmux.active then
  keymap.set("n", "<leader>mt", function()
    tmux.terminal("down")
  end, { desc = "Open tmux terminal below" })
  keymap.set("n", "<leader>mv", function()
    tmux.terminal("right")
  end, { desc = "Open tmux terminal to the right" })
  -- Ctrl+A is the tmux prefix.
  keymap.set("n", "<leader>va", "ggVG", { desc = "Select all" })
end

-- Resize windows with shift-arrow keys
keymap.set("n", "<S-Up>", ":resize -2<CR>", { desc = "Decrease window height" })
keymap.set("n", "<S-Down>", ":resize +2<CR>", { desc = "Increase window height" })
keymap.set("n", "<S-Left>", ":vertical resize -2<CR>", { desc = "Decrease window width" })
keymap.set("n", "<S-Right>", ":vertical resize +2<CR>", { desc = "Increase window width" })

-- Keep LazyVim's buffer deletion (Snacks.bufdelete), which preserves splits.

-- Keep cursor centered during half-page scrolling and search
keymap.set("n", "<C-d>", "<C-d>zz")
keymap.set("n", "<C-u>", "<C-u>zz")
keymap.set("n", "n", "nzzzv")
keymap.set("n", "N", "Nzzzv")

-- Paste over selection without losing the original register content
keymap.set("x", "<leader>p", [["_dP]], { desc = "Paste without overwriting register" })

-- Copy to system clipboard
keymap.set({ "n", "v" }, "<leader>y", [["+y]], { desc = "Copy to system clipboard" })
keymap.set("n", "<leader>Y", [["+Y]], { desc = "Copy line to system clipboard" })
