return {
  'AckslD/nvim-neoclip.lua',
  -- you'll need at least one of these
  enabled = false,
  dependencies = { { 'nvim-telescope/telescope.nvim' }, { 'ibhagwan/fzf-lua' }, { 'kkharji/sqlite.lua', module = 'sqlite' } },
  config = function()
    require('neoclip').setup {
      history = 1000,
      enable_persistent_history = true,
      length_limit = 1048576,
      continuous_sync = false,
      db_path = vim.fn.stdpath 'data' .. '/databases/neoclip.sqlite3',
      filter = nil,
      preview = true,
      prompt = nil,
      default_register = '"',
      default_register_macros = 'q',
      enable_macro_history = true,
      content_spec_column = false,
      disable_keycodes_parsing = false,
      dedent_picker_display = false,
      initial_mode = 'insert',
      on_select = {
        move_to_front = false,
        close_telescope = true,
      },
      on_paste = {
        set_reg = false,
        move_to_front = false,
        close_telescope = true,
      },
      on_replay = {
        set_reg = false,
        move_to_front = false,
        close_telescope = true,
      },
      on_custom_action = {
        close_telescope = true,
        initial_mode = 'insert',
      },
      keys = {
        telescope = {
          i = {
            select = '<cr>',
            paste = '<cr>',
            paste_behind = '<c-P>',
            replay = '<c-q>', -- replay a macro
            delete = '<c-d>', -- delete an entry
            edit = '<c-e>', -- edit an entry
            custom = {},
          },
          n = {
            select = '<cr>',
            paste = 'p',
            --- It is possible to map to more than one key.
            -- paste = { 'p', '<c-p>' },
            paste_behind = 'P',
            replay = 'q',
            delete = 'd',
            edit = 'e',
            custom = {},
          },
        },
        fzf = {
          select = 'default',
          paste = 'ctrl-p',
          paste_behind = 'ctrl-k',
          custom = {},
        },
      },
    }
    vim.keymap.set('n', '<m-p>', '<cmd>Telescope neoclip<cr>')
    vim.keymap.set('v', '<m-p>', '<cmd>Telescope neoclip<cr>')
  end,
}
