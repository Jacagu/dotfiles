return {
  'L3MON4D3/LuaSnip',
  dependencies = {
    'saadparwaiz1/cmp_luasnip',
    'rafamadriz/friendly-snippets',
  },
  config = function()
    local ls = require 'luasnip'
    local s = ls.snippet
    local t = ls.text_node
    local i = ls.insert_node

    ls.add_snippets('lua', {
      s('mutation', {
        t 'export const sessionCreated = mutation({ args: {}, handler: async (ctx)=> { }, });',
      }),
    })
  end,
}
