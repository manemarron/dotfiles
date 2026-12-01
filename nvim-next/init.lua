vim.g.mapleader = ' '
vim.g.maplocalleader = '\\'
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.termguicolors = true
vim.opt.signcolumn = 'yes'
vim.opt.expandtab = true
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.updatetime = 300
vim.opt.undofile = true
vim.opt.foldlevel = 99
vim.opt.conceallevel = 0
vim.diagnostic.config({ severity_sort = true, virtual_text = false })
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')
vim.keymap.set('n', '<leader>e', vim.diagnostic.open_float, { desc = 'Diagnostic details' })
vim.keymap.set('n', '<leader>q', vim.diagnostic.setqflist, { desc = 'Diagnostics to quickfix' })
vim.keymap.set('n', '<leader>?', function()
  vim.cmd('edit ' .. vim.fn.fnameescape(vim.fn.stdpath('config') .. '/CHEATSHEET.md'))
end, { desc = 'Open Neovim cheat sheet' })
vim.filetype.add({ extension = { template = 'yaml', tfvars = 'terraform-vars' } })
require('config.lazy')
