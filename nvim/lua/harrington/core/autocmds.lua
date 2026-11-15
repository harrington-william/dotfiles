-- `autoread` only takes effect when Neovim actually checks the file on
-- disk. By default that check happens on few events, so an external edit
-- (an AI tool, git checkout, etc.) isn't picked up until you do something
-- like switch buffers. These autocmds make Neovim check more eagerly,
-- closer to how VSCode's file watcher behaves.

local augroup = vim.api.nvim_create_augroup("HarringtonAutoRead", { clear = true })

-- Check when focus returns to Neovim or the terminal buffer is entered/left
vim.api.nvim_create_autocmd({ "FocusGained", "TermClose", "TermLeave" }, {
  group = augroup,
  command = "checktime",
})

-- Check while idle, with no keys pressed, in normal and insert mode
vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
  group = augroup,
  command = "checktime",
})

-- Let you know when a buffer was reloaded from disk
vim.api.nvim_create_autocmd("FileChangedShellPost", {
  group = augroup,
  callback = function()
    vim.notify("File changed on disk, buffer reloaded", vim.log.levels.INFO)
  end,
})

-- Indentation per filetype: 4 spaces for Java, 2 spaces (the global
-- default set in options.lua) for everything else.
local indent_augroup = vim.api.nvim_create_augroup("HarringtonIndent", { clear = true })

vim.api.nvim_create_autocmd("FileType", {
  group = indent_augroup,
  pattern = "java",
  callback = function()
    vim.bo.shiftwidth = 4
    vim.bo.tabstop = 4
    vim.bo.softtabstop = 4
  end,
})
