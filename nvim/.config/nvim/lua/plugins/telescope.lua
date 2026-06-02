return {
  'nvim-telescope/telescope.nvim',
  dependencies = {
    { 'nvim-telescope/telescope-ui-select.nvim' },
    { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
    -- { 'nvim-telescope/telescope-dap.nvim' },
    {
      'jmbuhr/telescope-zotero.nvim',
      enabled = true,
      dev = false,
      dependencies = {
        { 'kkharji/sqlite.lua' },
      },
      config = function()
        vim.keymap.set('n', '<leader>fz', ':Telescope zotero<cr>', { desc = '[z]otero' })
      end,
    },
    {
      'radyz/telescope-gitsigns',
      dependencies = {
        'lewis6991/gitsigns.nvim',
        'nvim-telescope/telescope.nvim',
      },
    },
  },
  config = function()
    local telescope = require 'telescope'
    local actions = require 'telescope.actions'
    local previewers = require 'telescope.previewers'
    local new_maker = function(filepath, bufnr, opts)
      opts = opts or {}
      filepath = vim.fn.expand(filepath)
      ---@diagnostic disable-next-line: undefined-field
      vim.loop.fs_stat(filepath, function(_, stat)
        if not stat then
          return
        end
        if stat.size > 100000 then
          return
        else
          previewers.buffer_previewer_maker(filepath, bufnr, opts)
        end
      end)
    end

    local telescope_config = require 'telescope.config'
    -- Clone the default Telescope configuration
    local vimgrep_arguments = { unpack(telescope_config.values.vimgrep_arguments) }

    table.insert(vimgrep_arguments, '--glob')
    table.insert(vimgrep_arguments, '!docs/*')

    telescope.setup {
      defaults = {
        buffer_previewer_maker = new_maker,
        vimgrep_arguments = vimgrep_arguments,
        file_ignore_patterns = {
          'node_modules',
          '%_cache',
          '.git/',
          '.venv',
          'site_libs',
        },
        layout_strategy = 'flex',
        mappings = {
          i = {
            ['<esc>'] = actions.close,
            ['<c-j>'] = actions.move_selection_next,
            ['<c-k>'] = actions.move_selection_previous,
            ['<M-q>'] = actions.send_selected_to_qflist,
            ['<C-q>'] = actions.send_to_qflist,
          },
        },
      },
      pickers = {
        find_files = {
          hidden = false,
          find_command = {
            'rg',
            '--files',
            '--hidden',
            '--glob',
            '!.git/*',
            '--glob',
            '!**/.Rpro.user/*',
            '--glob',
            '!_site/*',
            '--glob',
            '!docs/**/*.html',
            '-L',
          },
        },
      },
      extensions = {
        ['ui-select'] = {
          require('telescope.themes').get_dropdown(),
        },
        fzf = {
          fuzzy = true, -- false will only do exact matching
          override_generic_sorter = true, -- override the generic sorter
          override_file_sorter = true, -- override the file sorter
          case_mode = 'smart_case', -- or "ignore_case" or "respect_case"
        },
      },
    }
    telescope.load_extension 'fzf'
    telescope.load_extension 'git_signs'
    telescope.load_extension 'ui-select'
    -- telescope.load_extension 'dap'
    telescope.load_extension 'zotero'
  end,
}
