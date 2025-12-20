return {
  'catppuccin/nvim',
  name = 'catppuccin',
  commit = '49de2b74a59bfdbb2043ab406cb3b803f0f05810',
  lazy = false,
  priority = 1000,
  config = function()
    require('catppuccin').setup {
      flavour = true and 'mocha' or 'macchiato',
      transparent_background = true,
      float = {
        transparent = true,
      },
      styles = {
        keywords = { 'bold' },
        functions = { 'italic' },
      },
      integrations = {
        alpha = false,
        neogit = true,
        nvimtree = false,
        treesitter_context = true,
        rainbow_delimiters = true,
        mini = { enabled = false },
        dropbar = { enabled = false },
        illuminate = { enabled = false },
        mason = true,
        noice = true,
        snacks = true,
        neotest = true,
        blink_cmp = true,
        which_key = true,
        nvim_surround = true,
        telescope = { style = true },
      },
      custom_highlights = function(colors)
        return {
          IblIndent = { fg = colors.surface1 },
          -- custom
          PanelHeading = {
            fg = colors.lavender,
            bg = true and colors.none or colors.crust,
            style = { 'bold', 'italic' },
          },

          -- snacks.nvim]
          SnacksIndent = { fg = colors.surface0 },
          SnacksIndentScope = { fg = colors.lavender },
          SnacksIndentChunk = { fg = colors.lavender },

          -- lazy.nvim
          LazyH1 = {
            bg = true and colors.none or colors.peach,
            fg = true and colors.lavender or colors.base,
            style = { 'bold' },
          },
          LazyButton = {
            bg = colors.none,
            fg = true and colors.overlay0 or colors.subtext0,
          },
          LazyButtonActive = {
            bg = true and colors.none or colors.overlay1,
            fg = true and colors.lavender or colors.base,
            style = { 'bold' },
          },
          LazySpecial = { fg = colors.green },

          FloatBorder = {
            fg = true and colors.blue or colors.mantle,
            bg = true and colors.none or colors.mantle,
          },

          FloatTitle = {
            fg = true and colors.lavender or colors.base,
            bg = true and colors.none or colors.lavender,
          },
          -- Highlight del yank
          TextYankPost = {
            fg = colors.none,
            bg = colors.overlay1, -- un color más sutil
            style = { 'nocombine' },
          },
        }
      end,
    }
    vim.cmd.colorscheme 'catppuccin'
    require 'config.legacy_ts_links'
  end,
}
