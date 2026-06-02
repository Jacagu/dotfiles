return {
  filetypes = { 'javascriptreact', 'typescriptreact', 'javascript', 'typescript' },
  -- fuerza offsets esperados por TS (reduce bugs raros de WorkspaceEdit)
  -- capabilities = (function()
  --   local caps = vim.lsp.protocol.make_client_capabilities()
  --   -- si usas cmp_nvim_lsp:
  --   pcall(function()
  --     caps = require('cmp_nvim_lsp').default_capabilities(caps)
  --   end)
  --   caps.offsetEncoding = { 'utf-16' }
  --   caps.positionEncodings = { 'utf-16' } -- clave para evitar el warning
  --   return caps
  -- end)(),
  settings = {
    typescript = {
      inlayHints = {
        includeInlayParameterNameHints = 'all',
        includeInlayParameterNameHintsWhenArgumentMatchesName = false,
        includeInlayFunctionParameterTypeHints = true,
        includeInlayVariableTypeHints = true,
        includeInlayVariableTypeHintsWhenTypeMatchesName = false,
        includeInlayPropertyDeclarationTypeHints = true,
        includeInlayFunctionLikeReturnTypeHints = true,
        includeInlayEnumMemberValueHints = true,
      },
    },
    javascript = {
      inlayHints = {
        includeInlayParameterNameHints = 'all',
        includeInlayParameterNameHintsWhenArgumentMatchesName = false,
        includeInlayFunctionParameterTypeHints = true,
        includeInlayVariableTypeHints = true,
        includeInlayVariableTypeHintsWhenTypeMatchesName = false,
        includeInlayPropertyDeclarationTypeHints = true,
        includeInlayFunctionLikeReturnTypeHints = true,
        includeInlayEnumMemberValueHints = true,
      },
    },
  },

  -- CLAVE: evita single-file mode (causa t’pica de rename no project-wide)
  workspace_required = true,
  single_file_support = false, -- opcional, pero yo lo pondr’a

  -- si quieres, deja tus capabilities como las ten’as (no es lo principal del rename)
  capabilities = {
    textDocument = {
      completion = {
        dynamicRegistration = true,
      },
    },
  },
}
