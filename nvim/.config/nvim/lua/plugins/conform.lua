return { -- Autoformat
  'stevearc/conform.nvim',
  event = { 'BufReadPre', 'BufNewFile' },
  config = function()
    local conform = require 'conform'

    local format = function()
      conform.format { async = true }
    end

    local format_normal = function()
      vim.lsp.buf.format { async = true }
    end

    vim.keymap.set('n', '<leader>lf', format, { desc = 'Format buffer' })
    -- vim.keymap.set('n', '<leader>fl', format_normal, { desc = 'format normal' })

    conform.setup {

      notify_on_error = false,
      format_on_save = function(bufnr)
        -- Disable with a global or buffer-local variable
        if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
          return
        end
        return { timeout_ms = 2000, lsp_format = 'fallback' }
      end,
      formatters_by_ft = {
        -- typescript = { 'eslint_d', 'prettier' },
        -- javascript = { 'eslint_d', 'prettier' },
        -- typescriptreact = { 'eslint_d', 'prettier' },
        -- javascriptreact = { 'eslint_d', 'prettier' },
        -- css = { 'prettier' },
        html = { 'prettier' },
        -- json = { 'prettier' },
        yaml = { 'prettier' },
        markdown = { 'prettier' },

        css = { 'biome-check' },
        typescript = { 'biome-check' },
        javascript = { 'biome-check' },
        typescriptreact = { 'biome-check' },
        javascriptreact = { 'biome-check' },
        json = { 'biome-check' },

        lua = { 'stylua' },
        python = { 'ruff_fix', 'ruff_organize_imports', 'ruff_format', 'ruff' },
        purescript = { 'purs-tidy' },
        sh = { 'shfmt' },
        bash = { 'shfmt' },
        terraform = { 'terraform_fmt' },
        r = { 'air' },
        haskell = { 'ormolu' },
      },
      formatters = {
        mystylua = {
          command = 'stylua',
          args = { '--indent-type', 'Spaces', '--indent-width', '2', '-' },
        },
      },
    }
    -- Customize the "injected" formatter
    require('conform').formatters.injected = {
      -- Set the options field
      options = {
        -- Set to true to ignore errors
        ignore_errors = false,
        -- Map of treesitter language to file extension
        -- A temporary file name with this extension will be generated during formatting
        -- because some formatters care about the filename.
        lang_to_ext = {
          bash = 'sh',
          c_sharp = 'cs',
          elixir = 'exs',
          javascript = 'js',
          julia = 'jl',
          latex = 'tex',
          markdown = 'md',
          python = 'python',
          ruby = 'rb',
          rust = 'rs',
          teal = 'tl',
          r = 'r',
          typescript = 'ts',
        },
        -- Map of treesitter language to formatters to use
        -- (defaults to the value from formatters_by_ft)
        lang_to_formatters = {},
      },
    }

    vim.api.nvim_create_user_command('FormatDisable', function(args)
      if args.bang then
        -- FormatDisable! will disable formatting just for this buffer
        vim.b.disable_autoformat = true
      else
        vim.g.disable_autoformat = true
      end
    end, {
      desc = 'Disable autoformat-on-save',
      bang = true,
    })
    vim.api.nvim_create_user_command('FormatEnable', function()
      vim.b.disable_autoformat = false
      vim.g.disable_autoformat = false
    end, {
      desc = 'Re-enable autoformat-on-save',
    })

    vim.cmd 'FormatDisable'
  end,
}
