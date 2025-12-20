-- lazy.nvim:
return { -- This file contains the configuration for the vim-multiple-cursors plugin in Neovim.
  {
    -- Plugin: vim-multiple-cursors
    -- URL: https://github.com/terryma/vim-multiple-cursors
    -- Description: A Vim plugin that allows multiple cursors for simultaneous editing.
    'mg979/vim-visual-multi',
    enabled = false,
  },
  {
    'smoka7/multicursors.nvim',
    enabled = false,
    event = 'VeryLazy',
    dependencies = {
      'nvimtools/hydra.nvim',
    },
    opts = {
      DEBUG_MODE = false,
      create_commands = true, -- create Multicursor user commands
      updatetime = 50, -- selections get updated if this many milliseconds nothing is typed in the insert mode see :help updatetime
      nowait = true, -- see :help :map-nowait
      mode_keys = {
        append = 'a',
        change = 'c',
        extend = 'e',
        insert = 'i',
      }, -- set bindings to start these modes
      insert_keys = {},
      normal_keys = {},
      extend_keys = {},
      -- desactivar hints
      hint_config = false,
    },
    cmd = { 'MCstart', 'MCvisual', 'MCclear', 'MCpattern', 'MCvisualPattern', 'MCunderCursor' },
    keys = {
      {
        mode = { 'v', 'n' },
        '<Leader>m',
        '<cmd>MCstart<cr>',
        desc = 'Create a selection for selected text or word under the cursor',
      },
    },
  },
}
