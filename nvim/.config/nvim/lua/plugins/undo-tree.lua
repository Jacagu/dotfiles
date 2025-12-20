return {
  'mbbill/undotree',
  config = function()
    local keymap = vim.keymap

    keymap.set('n', '<leader>u', '<cmd>UndotreeToggle<cr>', { desc = 'Toggle undo tree' })
  end,
}
