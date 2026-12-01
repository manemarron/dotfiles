return {
  { 'mason-org/mason.nvim', lazy = false, priority = 900,
    opts = { registries = { 'github:mason-org/mason-registry', 'github:Crashdummyy/mason-registry' } },
  },
  { 'saghen/blink.cmp', version = '1.*',
    opts = { keymap = { preset = 'default' }, signature = { enabled = true } },
  },
  { 'neovim/nvim-lspconfig',
    dependencies = { 'mason-org/mason.nvim', 'saghen/blink.cmp' },
    config = function()
      vim.lsp.config('*', { capabilities = require('blink.cmp').get_lsp_capabilities() })
      vim.lsp.config('vtsls', { settings = { vtsls = { autoUseWorkspaceTsdk = true } } })
      -- The nearest Terraform directory is the workspace; avoid treating the entire repo as one module.
      vim.lsp.config('terraformls', {
        root_dir = function(bufnr, on_dir)
          local name = vim.api.nvim_buf_get_name(bufnr)
          if name ~= '' then on_dir(vim.fs.dirname(name)) end
        end,
      })
      vim.lsp.config('yamlls', { settings = { yaml = {
        format = { enable = false },
        customTags = { '!Ref', '!Sub', '!Sub sequence', '!GetAtt', '!GetAtt sequence',
          '!Join sequence', '!If sequence', '!FindInMap sequence', '!ImportValue',
          '!Select sequence', '!Split sequence', '!GetAZs', '!Base64', '!Cidr sequence',
          '!And sequence', '!Or sequence', '!Not sequence', '!Equals sequence',
          '!Condition', '!Transform mapping', '!Length sequence', '!ToJsonString mapping', '!ToJsonString sequence' },
        -- Add explicit CloudFormation schema -> template glob associations here if needed.
        -- cfn-lint supplies AWS semantic validation in this starter.
      } } })
      vim.lsp.enable({ 'vtsls', 'eslint', 'html', 'cssls', 'jsonls', 'yamlls', 'terraformls' })
      vim.api.nvim_create_autocmd('LspAttach', { callback = function(event)
        local function map(key, fn, desc)
          vim.keymap.set('n', key, fn, { buffer = event.buf, desc = desc })
        end
        map('gd', vim.lsp.buf.definition, 'Definition')
        map('gr', vim.lsp.buf.references, 'References')
        map('gi', vim.lsp.buf.implementation, 'Implementation')
        map('K', vim.lsp.buf.hover, 'Documentation')
        map('<F2>', vim.lsp.buf.rename, 'Rename')
        map('<leader>ca', vim.lsp.buf.code_action, 'Code actions')
        map('<leader>cl', vim.lsp.codelens.run, 'Run code lens')
      end })
    end,
  },
  { 'seblyng/roslyn.nvim', ft = { 'cs', 'razor' }, dependencies = { 'neovim/nvim-lspconfig' },
    opts = {
      choose_target = function(targets)
        for _, target in ipairs(targets) do
          if target:match('Gbm%.Advisors%.Api%.Serverless%.sln$') then return target end
        end
      end,
    },
    config = function(_, opts)
      vim.lsp.config('roslyn', {
        cmd = {
          vim.fn.stdpath('data') .. '/mason/bin/roslyn-language-server',
          '--stdio',
        },
        settings = {
          ['csharp|background_analysis'] = {
            dotnet_analyzer_diagnostics_scope = 'openFiles',
            dotnet_compiler_diagnostics_scope = 'openFiles',
          },
        },
      })
      require('roslyn').setup(opts)
    end,
  },
}
