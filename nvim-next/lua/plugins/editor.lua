return {
  { 'github/copilot.vim',
    init = function() vim.g.copilot_no_tab_map = true end,
    config = function()
      vim.keymap.set('i', '<C-g>j', 'copilot#Accept("")', {
        expr = true, replace_keycodes = false, desc = 'Accept Copilot suggestion',
      })
    end,
  },
  { 'folke/sidekick.nvim',
    cmd = 'Sidekick',
    opts = { nes = { enabled = false } },
    keys = {
      { '<leader>cc', function()
        require('sidekick.cli').toggle({ name = 'copilot', focus = true })
      end, desc = 'Toggle GitHub Copilot CLI' },
      { '<leader>cc', function()
        require('sidekick.cli').send({
          name = 'copilot', msg = '{selection}', focus = true, submit = false,
        })
      end, mode = 'x', desc = 'Send selection to GitHub Copilot CLI' },
      { '<leader>cd', function()
        require('sidekick.cli').toggle({ name = 'codex', focus = true })
      end, desc = 'Toggle Codex CLI' },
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
