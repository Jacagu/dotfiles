return {

  {
    'lukas-reineke/indent-blankline.nvim',
    main = 'ibl',
    opts = {
      indent = { char = '│' },
      scope = { enabled = false, show_start = false, show_end = false },
      exclude = {
        filetypes = { 'help', 'dashboard', 'lazy', 'NvimTree' },
      },
    },
  },
  {
    'echasnovski/mini.indentscope',
    version = '*',
    enabled = false,
    config = function()
      local indentscope = require 'mini.indentscope'
      indentscope.setup {
        symbol = '│',
        options = { try_as_border = true },
        draw = {
          delay = 0,
          animation = indentscope.gen_animation.none(),
        },
      }
    end,
  },
}
