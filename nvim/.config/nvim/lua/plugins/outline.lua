return { -- show tree of symbols in the current file
  'hedyhli/outline.nvim',
  enabled = false,
  cmd = 'Outline',
  keys = {
    { '<leader>lo', ':Outline<cr>', desc = 'symbols outline' },
  },
  opts = {
    providers = {
      priority = { 'markdown', 'lsp', 'norg' },
      -- Configuration for each provider (3rd party providers are supported)
      lsp = {
        -- Lsp client names to ignore
        blacklist_clients = {},
      },
    },
  },
}
