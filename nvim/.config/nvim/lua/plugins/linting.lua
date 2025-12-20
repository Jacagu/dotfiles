return {
  'mfussenegger/nvim-lint',
  event = { 'BufReadPre', 'BufNewFile', 'InsertLeave' },
  config = function()
    local lint = require 'lint'

    -- Variable para controlar si el linting está habilitado
    local linting_enabled = true

    lint.linters_by_ft = {
      -- javascript = { 'eslint_d' },
      -- typescript = { 'eslint_d' },
      -- javascriptreact = { 'eslint_d' },
      -- typescriptreact = { 'eslint_d' },

      javascript = { 'biomejs' },
      typescript = { 'biomejs' },
      javascriptreact = { 'biomejs' },
      typescriptreact = { 'biomejs' },
      css = { 'biomejs' },
      json = { 'biomejs' },

      python = { 'ruff' },
      terraform = { 'tflint' },

      elixir = { 'credo' },
    }

    local lint_augroup = vim.api.nvim_create_augroup('lint', { clear = true })

    -- Función wrapper para verificar si el linting está habilitado
    local function conditional_lint()
      if linting_enabled then
        lint.try_lint()
      end
    end

    vim.api.nvim_create_autocmd({ 'BufEnter', 'BufWritePost', 'InsertLeave' }, {
      group = lint_augroup,
      callback = conditional_lint,
    })

    -- Keymap para hacer linting manual
    vim.keymap.set('n', '<leader>ll', conditional_lint, {
      desc = 'Trigger linting suggestions for current file',
    })

    -- Keymaps para activar/desactivar linting
    vim.keymap.set('n', '<leader>lle', function()
      linting_enabled = true
      print 'Linting enabled'
      conditional_lint() -- Ejecutar linting inmediatamente
    end, { desc = 'Enable linting' })

    vim.keymap.set('n', '<leader>lld', function()
      linting_enabled = false
      -- Limpiar diagnósticos existentes
      vim.diagnostic.reset(vim.api.nvim_create_namespace 'lint')
      print 'Linting disabled'
    end, { desc = 'Disable linting' })

    -- Toggle linting on/off
    vim.keymap.set('n', '<leader>lt', function()
      linting_enabled = not linting_enabled
      if linting_enabled then
        print 'Linting enabled'
        conditional_lint()
      else
        vim.diagnostic.reset(vim.api.nvim_create_namespace 'lint')
        print 'Linting disabled'
      end
    end, { desc = 'Toggle linting on/off' })

    -- Comando para mostrar información de linters
    vim.api.nvim_create_user_command('LintInfo', function()
      local filetype = vim.bo.filetype
      local linters = require('lint').linters_by_ft[filetype]
      local status = linting_enabled and 'enabled' or 'disabled'

      print('Linting status: ' .. status)
      if linters then
        print('Linters for ' .. filetype .. ': ' .. table.concat(linters, ', '))
      else
        print('No linters configured for filetype: ' .. filetype)
      end
    end, {})

    -- Comandos para activar/desactivar desde la línea de comandos
    vim.api.nvim_create_user_command('LintEnable', function()
      linting_enabled = true
      print 'Linting enabled'
      conditional_lint()
    end, {})

    vim.api.nvim_create_user_command('LintDisable', function()
      linting_enabled = false
      vim.diagnostic.reset(vim.api.nvim_create_namespace 'lint')
      print 'Linting disabled'
    end, {})

    vim.api.nvim_create_user_command('LintToggle', function()
      linting_enabled = not linting_enabled
      if linting_enabled then
        print 'Linting enabled'
        conditional_lint()
      else
        vim.diagnostic.reset(vim.api.nvim_create_namespace 'lint')
        print 'Linting disabled'
      end
    end, {})

  end,
}
