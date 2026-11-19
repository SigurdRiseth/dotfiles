vim.opt.number = true
vim.opt.cursorline = true
vim.opt.relativenumber = true
vim.opt.shiftwidth = 4

-- Treat ambiguous .tex files as LaTeX rather than plain TeX
vim.g.tex_flavor = 'latex'

-- Native autocompletion: LSP (omnifunc) first, then words from open buffers
vim.opt.autocomplete = true
vim.opt.complete = 'o,.,w,b'
vim.opt.completeopt = { 'menuone', 'noselect', 'popup' }
