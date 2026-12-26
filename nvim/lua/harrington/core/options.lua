vim.cmd("let g:netrw_liststyle = 3")

local opt = vim.opt

opt.relativenumber = true
opt.number = true

opt.cursorline = true
vim.api.nvim_set_hl(0, "CursorLine", { bg = "#2e3440", bold = true })

-- Tabs & indentation
opt.tabstop = 2
opt.shiftwidth = 2
opt.expandtab = true
opt.autoindent = true

-- Search
opt.ignorecase = true
opt.smartcase = true

-- Theme
opt.termguicolors = true
opt.background = "dark"

opt.backspace = "indent,eol,start"

-- Reload files changed on disk
opt.autoread = true

-- Clipboard
opt.clipboard:append("unnamedplus")

-- Windows
opt.splitright = true
opt.splitbelow = true
