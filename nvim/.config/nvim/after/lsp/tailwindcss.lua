return {
  filetypes = {
    'html',
    'javascript',
    'typescript',
    'typescriptreact',
    'javascriptreact',
    'css',
    'sass',
    'scss',
    'less',
    'svelte',
  },

  settings = {
    tailwindCSS = {
      experimental = {
        classRegex = {
          { '(["\'`][^"\'`]*.*?["\'`])', '["\'`]([^"\'`]*).*?["\'`]' },
        },
      },
    },
  },
}
