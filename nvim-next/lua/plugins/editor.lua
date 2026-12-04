return {
  { 'github/copilot.vim',
    init = function() vim.g.copilot_no_tab_map = true end,
    config = function()
      vim.keymap.set('i', '<C-g>j', 'copilot#Accept("")', {
        expr = true, replace_keycodes = false, desc = 'Accept Copilot suggestion',
      })
    end,
  },
  { 'CopilotC-Nvim/CopilotChat.nvim',
    dependencies = { 'nvim-lua/plenary.nvim' },
    opts = {},
    keys = {
      { '<leader>cc', '<cmd>CopilotChatToggle<CR>', desc = 'Toggle Copilot Chat' },
    },
  },
  { 'folke/snacks.nvim', priority = 1000, lazy = false,
    opts = { picker = { enabled = true } },
    keys = {
      { '<leader>ff', function() Snacks.picker.files() end, desc = 'Files' },
      { '<leader>fg', function() Snacks.picker.grep() end, desc = 'Search text' },
      { '<leader>fb', function() Snacks.picker.buffers() end, desc = 'Buffers' },
      { '<leader>fs', function() Snacks.picker.lsp_symbols() end, desc = 'Document symbols' },
    },
  },
  { 'lewis6991/gitsigns.nvim', opts = {} },
  { 'tpope/vim-fugitive' },
  { 'nvim-mini/mini.pairs', opts = {} },
  { 'nvim-treesitter/nvim-treesitter', branch = 'main', lazy = false, build = ':TSUpdate',
    config = function()
      vim.api.nvim_create_autocmd('FileType', {
        pattern = { 'cs', 'javascript', 'javascriptreact', 'typescript', 'typescriptreact',
          'html', 'css', 'scss', 'json', 'jsonc', 'yaml', 'terraform', 'terraform-vars', 'lua', 'markdown' },
        callback = function(event)
          local ok = pcall(vim.treesitter.start, event.buf)
          if ok then
            vim.wo.foldmethod = 'expr'
            vim.wo.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
          end
        end,
      })
    end,
  },
}
