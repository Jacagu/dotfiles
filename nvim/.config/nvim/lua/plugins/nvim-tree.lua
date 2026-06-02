return {
  { -- filetree
    'nvim-tree/nvim-tree.lua',
    dependencies = 'nvim-tree/nvim-web-devicons',
    enabled = true,
    config = function()
      vim.g.loaded_netrw = 1
      vim.g.loaded_netrwPlugin = 1

      require('nvim-tree').setup {
        sort = {
          folders_first = false,
        },
        on_attach = function(bufnr)
          local api = require 'nvim-tree.api'
          api.config.mappings.default_on_attach(bufnr)

          -- d = enviar a papelera (suave)
          vim.keymap.set('n', 'd', api.fs.trash, { buffer = bufnr, desc = 'Move to Trash', nowait = true })
          -- D = borrar permanente (duro)
          vim.keymap.set('n', 'D', api.fs.remove, { buffer = bufnr, desc = 'Delete permanently' })
        end,
        disable_netrw = true,
        update_focused_file = {
          enable = true,
        },
        git = {
          enable = true,
          ignore = false,
          timeout = 500,
        },
        diagnostics = {
          enable = true,
        },
        view = {
          width = 35,
          relativenumber = true,
        },
        actions = {
          open_file = {
            window_picker = {
              enable = false,
            },
          },
        },
      }
    end,
  },

  {
    'antosha417/nvim-lsp-file-operations',
    dependencies = {
      'nvim-lua/plenary.nvim',
      -- Uncomment whichever supported plugin(s) you use
      'nvim-tree/nvim-tree.lua',
      -- "nvim-neo-tree/neo-tree.nvim",
      -- "simonmclean/triptych.nvim"
    },
    config = function()
      require('lsp-file-operations').setup()
    end,
  },
}
