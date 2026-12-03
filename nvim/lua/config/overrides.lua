-- This file, instead of ~~/lua/config/keymaps.lua because LazyVim clobbers that file.
-- {{{ Formatting
-- Colors
vim.o.termguicolors = true -- Enable 24-bit RGB colors

-- Text
vim.o.tabstop = 4 -- Number of spaces a tab represents
vim.o.shiftwidth = 4 -- Number of spaces for each indentation
vim.o.expandtab = false -- Sue me
vim.o.smartindent = true -- Automatically indent new lines
--vim.o.number = true -- Enable line numbers
vim.o.relativenumber = true -- Enable relative line numbers
vim.o.cursorline = true -- Highlight the current line
vim.o.wrap = false -- Disable line wrapping
vim.opt.listchars = {
	eol = "↵",
	tab = "→ ", --'» ',
	trail = "°",
}

-- Folds
vim.opt.foldenable = true
vim.opt.foldmethod = "marker"
vim.opt.foldmarker = "{{{,}}}"
-- }}}

-- {{{ keymaps
-- I never want to yank on paste and I've lost so much time trying to look this up LOL
vim.keymap.set("x", "p", "P")
--vim.keymap.set('n', 'M', 'what's the motion command long name?')
-- }}}

vim.o.shell = "/bin/bash"
