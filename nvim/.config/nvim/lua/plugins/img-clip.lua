return { -- paste an image from the clipboard or drag-and-drop
  'HakonHarnes/img-clip.nvim',
  event = 'BufEnter',
  ft = { 'latex' },
  opts = {
    default = {
      dir_path = 'img',
    },
  },
  config = function(_, opts)
    require('img-clip').setup(opts)
    vim.keymap.set('n', '<leader>ii', ':PasteImage<cr>', { desc = 'insert [i]mage from clipboard' })
  end,
}
