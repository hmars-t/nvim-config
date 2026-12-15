-- Personal options (override LazyVim defaults)

local opt = vim.opt

-- Line numbers
opt.number = true
opt.relativenumber = true

-- Indentation: 4 spaces (Python default)
opt.tabstop = 4
opt.shiftwidth = 4
opt.expandtab = true
opt.autoindent = true
opt.smartindent = true

-- Line wrapping & scrolling
opt.wrap = false
opt.scrolloff = 8
opt.sidescrolloff = 8

-- Search
opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = true
opt.inccommand = "split" -- live preview of substitution

-- Appearance
opt.background = "dark"
opt.fillchars:append({ eob = " " }) -- hide tildes at end of buffer

-- Split windows direction
opt.splitright = true
opt.splitbelow = true

-- System clipboard
opt.clipboard:append("unnamedplus")

-- Performance & timeouts
opt.updatetime = 250
opt.timeoutlen = 800 -- Allow time to learn multi-key mappings.
