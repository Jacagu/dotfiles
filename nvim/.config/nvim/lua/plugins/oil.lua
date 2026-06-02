return { -- edit the file system as a buffer
  'stevearc/oil.nvim',
  opts = {
    keymaps = {
      ['<C-s>'] = false,
      ['<C-h>'] = false,
      ['<C-l>'] = false,
    },
    view_options = {
      show_hidden = true,
    },
  },
  config = function()
    require('oil').setup {
      sort = {
        { 'name', 'asc' },
      },
      lsp_file_methods = {
        -- Enable or disable LSP file operations
        enabled = true,
        -- Time to wait for LSP file operations to complete before skipping
        timeout_ms = 20000,
        -- Set to true to autosave buffers that are updated with LSP willRenameFiles
        -- Set to "unmodified" to only save unmodified buffers
        autosave_changes = false,
      },
      delete_to_trash = true,
    }
  end,
  dependencies = { 'nvim-tree/nvim-web-devicons' },
  keys = {
    { '-', ':Oil<cr>', desc = 'oil' },
  },
  cmd = 'Oil',
}
