return {
  settings = {
    Lua = {
      hint = {
        enable = true,
      },
      completion = {
        callSnippet = 'Replace',
      },
      runtime = {
        version = 'LuaJIT',
        -- plugin = lua_plugin_paths, -- handled by lazydev
      },
      diagnostics = {
        disable = { 'trailing-space' },
        globals = { 'vim' },
      },
      workspace = {
        -- library = lua_library_files, -- handled by lazydev
        checkThirdParty = false,
      },
      doc = {
        privateName = { '^_' },
      },
      telemetry = {
        enable = false,
      },
    },
  },
}
