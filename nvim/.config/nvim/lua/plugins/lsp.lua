vim.lsp.enable('gleam')

return {
  'williamboman/mason-lspconfig.nvim',
  opts = {
    ensure_installed = {
      'lua_ls',
    },
  },
  dependencies = {
    'neovim/nvim-lspconfig',
    { 'williamboman/mason.nvim', opts = {} },
  },
}
