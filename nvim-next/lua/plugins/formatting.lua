return {
  { 'stevearc/conform.nvim',
    opts = {
      formatters_by_ft = {
        javascript = { 'prettier' }, javascriptreact = { 'prettier' },
        typescript = { 'prettier' }, typescriptreact = { 'prettier' },
        html = { 'prettier' }, css = { 'prettier' }, scss = { 'prettier' },
        json = { 'prettier' }, jsonc = { 'prettier' }, yaml = { 'prettier' },
        markdown = { 'prettier' }, terraform = { 'terraform_fmt' },
        ['terraform-vars'] = { 'terraform_fmt' }, lua = { 'stylua' },
      },
      -- Format manually until each repository's output has been reviewed.
    },
    config = function(_, opts)
      require('conform').setup(opts)
      vim.keymap.set({ 'n', 'x' }, '<leader>cf', function()
        if vim.bo.filetype == 'cs' then
          vim.lsp.buf.format({ name = 'roslyn', async = false, timeout_ms = 5000 })
        else
          require('conform').format({ lsp_format = 'never', timeout_ms = 5000 })
        end
      end, { desc = 'Format buffer or selection' })
    end,
  },
  { 'mfussenegger/nvim-lint',
    config = function()
      local lint = require('lint')
      local function run()
        local ft = vim.bo.filetype
        if ft == 'terraform' or ft == 'terraform-vars' then
          lint.try_lint('tflint', { cwd = vim.fn.expand('%:p:h') })
        elseif ft == 'yaml' or ft == 'json' then
          -- Content detection keeps the standard YAML/JSON filetype.
          local text = table.concat(vim.api.nvim_buf_get_lines(0, 0, -1, false), '\n')
          if text:find('AWSTemplateFormatVersion', 1, true)
              or (text:find('Resources', 1, true) and text:match('AWS::[%w]+::[%w]+')) then
            lint.try_lint('cfn_lint')
          end
        end
      end
      vim.api.nvim_create_autocmd('BufWritePost', { callback = run })
      vim.api.nvim_create_user_command('Lint', run, {})
      -- Explicit fallback for templates that content detection cannot identify.
      vim.api.nvim_create_user_command('CfnLint', function() lint.try_lint('cfn_lint') end, {})
    end,
  },
}
