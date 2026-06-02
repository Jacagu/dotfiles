return {

  filetypes = {},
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
