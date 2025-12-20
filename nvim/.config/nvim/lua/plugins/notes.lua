-- plugins for notetaking and knowledge management

return {
  {
    'MeanderingProgrammer/render-markdown.nvim',
    enabled = false,
    dependencies = { 'nvim-treesitter/nvim-treesitter', 'echasnovski/mini.nvim' }, -- if you use the mini.nvim suite
    -- dependencies = { 'nvim-treesitter/nvim-treesitter', 'echasnovski/mini.icons' }, -- if you use standalone mini plugins
    -- dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-tree/nvim-web-devicons' }, -- if you prefer nvim-web-devicons
    ---@module 'render-markdown'
    ---@type render.md.UserConfig
    opts = {},
  },
  {
    'iamcco/markdown-preview.nvim',
    cmd = { 'MarkdownPreviewToggle', 'MarkdownPreview', 'MarkdownPreviewStop' },
    ft = { 'markdown' },
    build = function()
      vim.fn['mkdp#util#install']()
    end,
  },
  {
    'jakewvincent/mkdnflow.nvim',
    enabled = true,
    config = function()
      local mkdnflow = require 'mkdnflow'
      mkdnflow.setup {}
    end,
  },

  {
    'epwalsh/obsidian.nvim',
    enabled = false,
    ft = 'markdown',
    event = {
      -- If you want to use the home shortcut '~' here you need to call 'vim.fn.expand'.
      -- E.g. "BufReadPre " .. vim.fn.expand "~" .. "/my-vault/**.md"
      'BufReadPre ' .. vim.fn.expand '~/notes/**/*.md',
      'BufNewFile ' .. vim.fn.expand '~/notes/**/*.md',
    },
    dependencies = {
      'nvim-lua/plenary.nvim',
    },
    keys = {
      -- daily notes
      -- { '<leader>nd', ':ObsidianToday<cr>', desc = 'obsidian [d]aily' },
      -- { '<leader>nt', ':ObsidianToday 1<cr>', desc = 'obsidian [t]omorrow' },
      -- { '<leader>ny', ':ObsidianToday -1<cr>', desc = 'obsidian [y]esterday' },
      -- links
      { '<leader>nb', ':ObsidianBacklinks<cr>', desc = 'obsidian [b]acklinks' },
      { '<leader>nl', ':ObsidianLinks<cr>', desc = 'obsidian [l]ink selection' },
      { '<leader>nf', ':ObsidianFollowLink<cr>', desc = 'obsidian [f]ollow link' },
      -- fuzzy search
      { '<leader>ns', ':ObsidianSearch<cr>', desc = 'obsidian [s]earch' },
      { '<leader>no', ':ObsidianQuickSwitch<cr>', desc = 'obsidian [o]pen quickswitch' },
      -- miscelaneous
      { '<leader>na', ':ObsidianNew<cr>', desc = 'obsidian [n]ew' },
      { '<leader>nO', ':ObsidianOpen<cr>', desc = 'obsidian [O]pen in app' },
      -- templates
      { '<leader>nt', ':ObsidianTemplate<cr>', desc = 'obsidian [t]emplate' },
    },
    config = function()
      ---@diagnostic disable-next-line: missing-fields
      require('obsidian').setup {
        disable_frontmatter = true,
        ui = {
          enable = true,
        },
        workspaces = {
          {
            name = 'jairocaballero',
            path = '~/obsidian/jairocaballero',
          },
        },
        mappings = {
          -- Overrides the 'gf' mapping to work on markdown/wiki links within your vault.
          ['gf'] = {
            action = function()
              return require('obsidian').util.gf_passthrough()
            end,
            opts = { noremap = false, expr = true, buffer = true },
          },
          -- create and toggle checkboxes
          ['<cr>'] = {
            action = function()
              local line = vim.api.nvim_get_current_line()
              if line:match '%s*- %[' then
                require('obsidian').util.toggle_checkbox()
              elseif line:match '%s*-' then
                vim.cmd [[s/-/- [ ]/]]
                vim.cmd.nohlsearch()
              end
            end,
            opts = { buffer = true },
          },
        },
        -- Optional, customize how names/IDs for new notes are created.
        note_id_func = function(title)
          -- Create note IDs in a Zettelkasten format with a timestamp and a suffix.
          -- In this case a note with the title 'My new note' will be given an ID that looks
          -- like '1657296016-my-new-note', and therefore the file name '1657296016-my-new-note.md'
          local suffix = ''
          if title ~= nil then
            -- If title is given, transform it into valid file name.
            suffix = title:gsub(' ', '-'):gsub('[^A-Za-z0-9-]', ''):lower()
          else
            -- If title is nil, just add 4 random uppercase letters to the suffix.
            for _ = 1, 4 do
              suffix = suffix .. string.char(math.random(65, 90))
            end
          end
          return tostring(os.time()) .. '-' .. suffix
        end,
      }

      vim.wo.conceallevel = 0
    end,
  },
}
