return {
  cmd = { 'node', 'master-css-language-server.cjs', '--stdio' },

  filetypes = {
    -- 'html',
    -- 'javascript',
    -- 'typescript',
    -- 'javascriptreact',
    -- 'typescriptreact',
    -- 'vue',
    -- 'svelte',
    -- 'astro',
  },

  root_dir = vim.fs.dirname(vim.fs.find({ 'master.css.ts', 'master.css.js', 'package.json' }, { upward = true })[1]),

  on_attach = function(client)
    -- client.server_capabilities.colorProvider = false
  end,
}
