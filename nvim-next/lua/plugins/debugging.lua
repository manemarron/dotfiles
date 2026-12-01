return {
  { 'mfussenegger/nvim-dap', dependencies = { 'rcarriga/nvim-dap-ui', 'nvim-neotest/nvim-nio' },
    config = function()
      local dap = require('dap')
      local ui = require('dapui')
      ui.setup()
      dap.adapters.netcoredbg = {
        type = 'executable',
        command = vim.env.NVIM_NETCOREDBG or (vim.fn.stdpath('data') .. '/mason/bin/netcoredbg'),
        args = { '--interpreter=vscode' },
        options = { detached = false },
      }
      -- Recognize the adapter type used by existing VS Code launch configurations.
      dap.adapters.coreclr = dap.adapters.netcoredbg
      dap.configurations.cs = {
        { name = 'Attach to .NET', type = 'netcoredbg', request = 'attach',
          processId = require('dap.utils').pick_process },
      }
      vim.api.nvim_create_user_command('DebugApi', function()
        local configs = require('dap.ext.vscode').getconfigs()
        for _, config in ipairs(configs) do
          if config.name == '.NET Core Launch (web)' then
            config.type = 'netcoredbg'
            -- Run the existing build-api command explicitly before this command.
            config.preLaunchTask = nil
            dap.run(config)
            return
          end
        end
        vim.notify('Start Neovim from advisors-api root so .vscode/launch.json can be found', vim.log.levels.ERROR)
      end, {})
      dap.adapters['pwa-node'] = { type = 'server', host = '127.0.0.1', port = '${port}',
        executable = {
            command = 'js-debug-adapter',
            args = { '${port}', '127.0.0.1' },
        } }
      dap.adapters['pwa-chrome'] = dap.adapters['pwa-node']
      for _, ft in ipairs({ 'javascript', 'javascriptreact', 'typescript', 'typescriptreact' }) do
        dap.configurations[ft] = {
          { name = 'Attach to Node inspector :9229', type = 'pwa-node', request = 'attach',
            port = 9229, cwd = '${workspaceFolder}', sourceMaps = true },
          { name = 'Launch browser for web app', type = 'pwa-chrome', request = 'launch',
            url = function() return vim.fn.input('App URL: ', 'http://localhost:4200') end,
            webRoot = '${workspaceFolder}', sourceMaps = true },
        }
      end
      dap.listeners.after.event_initialized['ui'] = function() ui.open() end
      vim.keymap.set('n', '<F5>', dap.continue, { desc = 'Debug continue' })
      vim.keymap.set('n', '<F10>', dap.step_over, { desc = 'Step over' })
      vim.keymap.set('n', '<F11>', dap.step_into, { desc = 'Step into' })
      vim.keymap.set('n', '<leader>db', dap.toggle_breakpoint, { desc = 'Breakpoint' })
      vim.keymap.set('n', '<leader>du', ui.toggle, { desc = 'Debug UI' })
      vim.keymap.set('n', '<leader>dx', dap.terminate, { desc = 'End debugging' })
    end,
  },
  { 'nvim-neotest/neotest', dependencies = {
      'nvim-lua/plenary.nvim', 'nvim-neotest/nvim-nio',
      'nvim-treesitter/nvim-treesitter', 'nsidorenco/neotest-vstest',
    },
    config = function()
      vim.g.neotest_vstest = { dap_settings = { type = 'netcoredbg' } }
      local test = require('neotest')
      test.setup({ adapters = { require('neotest-vstest') }, discovery = { enabled = false } })
      vim.keymap.set('n', '<leader>tn', function() test.run.run() end, { desc = 'Nearest test' })
      vim.keymap.set('n', '<leader>tf', function() test.run.run(vim.fn.expand('%')) end, { desc = 'Test file' })
      vim.keymap.set('n', '<leader>td', function() test.run.run({ strategy = 'dap' }) end, { desc = 'Debug nearest test' })
      vim.keymap.set('n', '<leader>ts', test.summary.toggle, { desc = 'Test summary' })
      vim.keymap.set('n', '<leader>to', test.output.open, { desc = 'Test output' })
    end,
  },
}
