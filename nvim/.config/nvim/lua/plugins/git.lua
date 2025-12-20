return {
  {
    'sindrets/diffview.nvim',
    event = { 'BufReadPre', 'BufNewFile' },
    config = function()
      local map = vim.keymap.set
      local opts = { noremap = true, silent = true }

      -- Abrir y cerrar
      map('n', '<leader>gdo', ':DiffviewOpen<CR>', opts)
      map('n', '<leader>gdc', ':DiffviewClose<CR>', opts)
      map('n', '<leader>gdh', ':DiffviewFileHistory<CR>', opts)
      map('n', '<leader>gdr', ':DiffviewRefresh<CR>', opts)

      -- Navegación dentro del panel de archivos
      map('n', '<leader>dj', ']c', { desc = 'Siguiente cambio' })
      map('n', '<leader>dk', '[c', { desc = 'Cambio anterior' })
      map('n', '<leader>dl', ':DiffviewToggleFiles<CR>', opts)

      -- Dentro de un diff buffer
      map('n', '<leader>gdp', ':DiffviewFocusFiles<CR>', opts) -- volver al panel
      map('n', '<leader>gdf', ':DiffviewFileHistory %<CR>', opts) -- historia del archivo actual
      map('n', '<leader>gda', ':diffget LOCAL<CR>', opts) -- aceptar cambio local
      map('n', '<leader>gdb', ':diffget BASE<CR>', opts) -- aceptar cambio base
      map('n', '<leader>gdt', ':diffget REMOTE<CR>', opts) -- aceptar cambio remoto
    end,
  },
  {
    'lewis6991/gitsigns.nvim',
    event = { 'BufReadPre', 'BufNewFile' },
    enabled = true,
    config = function()
      require('gitsigns').setup {
        on_attach = function(bufnr)
          local gitsigns = require 'gitsigns'

          local function map(mode, l, r, opts)
            opts = opts or {}
            opts.buffer = bufnr
            vim.keymap.set(mode, l, r, opts)
          end

          -- Navigation
          map('n', ']h', function()
            if vim.wo.diff then
              vim.cmd.normal { ']c', bang = true }
            else
              gitsigns.nav_hunk 'next'
            end
          end)

          map('n', '[h', function()
            if vim.wo.diff then
              vim.cmd.normal { '[c', bang = true }
            else
              gitsigns.nav_hunk 'prev'
            end
          end)

          -- Actions
          map('n', '<leader>hs', gitsigns.stage_hunk)
          map('n', '<leader>hr', gitsigns.reset_hunk)

          map('v', '<leader>hs', function()
            gitsigns.stage_hunk { vim.fn.line '.', vim.fn.line 'v' }
          end)

          map('v', '<leader>hr', function()
            gitsigns.reset_hunk { vim.fn.line '.', vim.fn.line 'v' }
          end)

          map('n', '<leader>hS', gitsigns.stage_buffer)
          map('n', '<leader>hR', gitsigns.reset_buffer)
          map('n', '<leader>hp', gitsigns.preview_hunk)
          map('n', '<leader>hi', gitsigns.preview_hunk_inline)

          map('n', '<leader>hb', function()
            gitsigns.blame_line { full = true }
          end)

          map('n', '<leader>hd', gitsigns.diffthis)

          map('n', '<leader>hD', function()
            gitsigns.diffthis '~'
          end)

          map('n', '<leader>hQ', function()
            gitsigns.setqflist 'all'
          end)
          map('n', '<leader>hq', gitsigns.setqflist)

          -- Toggles
          map('n', '<leader>tb', gitsigns.toggle_current_line_blame)
          -- map('n', '<leader>td', gitsigns.toggle_deleted)
          map('n', '<leader>tw', gitsigns.toggle_word_diff)

          -- Text object
          -- map({ 'o', 'x' }, 'ih', gitsigns.select_hunk)
        end,
      }
    end,
  },

  -- lazy.nvim
  {
    'akinsho/git-conflict.nvim',
    version = '*',
    config = function()
      require('git-conflict').setup {
        default_mappings = {
          ours = '<leader>gco',
          theirs = '<leader>gct',
          none = '<leader>gcn',
          both = '<leader>gcb',
          next = ']x',
          prev = '[x',
        },
      }
    end,
  },
  {
    'f-person/git-blame.nvim',
    enabled = false,
    event = { 'BufReadPre', 'BufNewFile' },
    init = function()
      require('gitblame').setup {
        enabled = false,
      }
      vim.g.gitblame_display_virtual_text = 1
      -- vim.g.gitblame_enable>gg', ':Neogit<cr>', desc = 'neo[g]it' },d = 0
    end,
  },

  { -- github PRs and the like with gh - cli
    'pwntester/octo.nvim',
    event = { 'BufReadPre', 'BufNewFile' },
    enabled = false,
    cmd = 'Octo',
    config = function()
      require('octo').setup()
      vim.keymap.set('n', '<leader>gpl', ':Octo pr list<cr>', { desc = 'octo [p]r list' })
      vim.keymap.set('n', '<leader>gpr', ':Octo review start<cr>', { desc = 'octo [r]eview' })
    end,
  },
}
