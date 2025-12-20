return {
  'mawkler/refjump.nvim',
  event = 'LspAttach', -- Uncomment to lazy load
  opts = {
    highlights = {
      enable = true, -- Highlight the LSP references on jump
      auto_clear  = true, -- Automatically clear highlights when cursor moves
    },
  },
}
