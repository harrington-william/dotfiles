vim.cmd("let g:netrw_liststyle = 3")

local opt = vim.opt

opt.relativenumber = true
opt.number = true

opt.cursorline = true
vim.api.nvim_set_hl(0, "CursorLine", { bg = "#2e3440", bold = true })

-- tabs & indentation
opt.tabstop = 2
opt.shiftwidth = 2
opt.expandtab = true
opt.autoindent = true

-- search
opt.ignorecase = true
opt.smartcase = true

-- theme
opt.termguicolors = true
opt.background = "dark"

opt.backspace = "indent,eol,start"

-- reload files changed on disk (e.g. by an AI tool outside Neovim)
opt.autoread = true

-- clipboard
opt.clipboard:append("unnamedplus")

-- windows
opt.splitright = true
opt.splitbelow = true



