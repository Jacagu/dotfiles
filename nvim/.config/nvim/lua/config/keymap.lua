-- required in which-key plugin spec in plugins/ui.lua as `require 'config.keymap'`
vim.g.mapleader = ' '

P = vim.print

-- Global variables
vim.g['reticulate_running'] = false

local nmap = function(key, effect)
  vim.keymap.set('n', key, effect, { silent = true, noremap = true })
end

local vmap = function(key, effect)
  vim.keymap.set('v', key, effect, { silent = true, noremap = true })
end

-- Basic navigation and editing
nmap('J', 'mzJ`z')
nmap('<c-d>', '<c-d>zz')
nmap('<c-u>', '<c-u>zz')
nmap('n', 'nzzzv')
nmap('N', 'Nzzzv')
nmap('G', 'Gzz')

-- Visual mode movements
vmap('J', ":m '>+1<cr>gv=gv")
vmap('K', ":m '<-2<cr>gv=gv")
vmap('>', '>gv')
vmap('<', '<gv')

-- -- move in command line
-- cmap('<C-a>', '<Home>')
--
-- -- save with ctrl+s
-- imap('<C-s>', '<esc>:update<cr><esc>')
-- nmap('<C-s>', '<cmd>:update<cr><esc>')
--
-- -- Move between windows using <ctrl> direction
-- nmap('<C-j>', '<C-W>j')
-- nmap('<C-k>', '<C-W>k')
-- nmap('<C-h>', '<C-W>h')
-- nmap('<C-l>', '<C-W>l')
--
-- Resize window using <shift> arrow keys
nmap('<S-Up>', '<cmd>resize +2<CR>')
nmap('<S-Down>', '<cmd>resize -2<CR>')
nmap('<S-Left>', '<cmd>vertical resize -2<CR>')
nmap('<S-Right>', '<cmd>vertical resize +2<CR>')
--
-- -- Add undo break-points
-- imap(',', ',<c-g>u')
-- imap('.', '.<c-g>u')
-- imap(';', ';<c-g>u')
--
nmap('Q', '<Nop>')
nmap('ZZ', '<Nop>')
nmap('Z', '<Nop>')

-- keep selection after indent/dedent

-- -- center after search and jumps
-- nmap('n', 'nzz')
-- nmap('<c-d>', '<c-d>zz')
-- nmap('<c-u>', '<c-u>zz')

-- move between splits and tabs
-- nmap('<c-h>', '<c-w>h')
-- nmap('<c-l>', '<c-w>l')
-- nmap('<c-j>', '<c-w>j')
-- nmap('<c-k>', '<c-w>k')
-- nmap('H', '<cmd>tabprevious<cr>')
-- nmap('L', '<cmd>tabnext<cr>')

local function toggle_light_dark_theme()
  if vim.o.background == 'light' then
    vim.o.background = 'dark'
  else
    vim.o.background = 'light'
  end
end

--show kepbindings with whichkey
--add your own here if you want them to
--show up in the popup as well

-- Normal mode mappings with silent option
local opts = { noremap = true, silent = true }

-- Regular keymaps
vim.keymap.set('n', '[q', ':silent cprev<cr>', opts)
vim.keymap.set('n', ']q', ':silent cnext<cr>', opts)
vim.keymap.set('n', '[t', require('todo-comments').jump_prev, opts)
vim.keymap.set('n', ']t', require('todo-comments').jump_next, opts)
vim.keymap.set('n', 'gN', 'Nzzzv', opts)
vim.keymap.set('n', 'gf', ':e <cfile><CR>', opts)
vim.keymap.set('n', 'gl', '<c-]>', opts)
vim.keymap.set('n', 'n', 'nzzzv', opts)
vim.keymap.set('n', 'z?', ':setlocal spell!<cr>', opts)
vim.keymap.set('n', 'zl', ':Telescope spell_suggest<cr>', opts)

-- Leader keymaps
vim.keymap.set('n', '<leader>nh', ':nohl<cr>', opts)
vim.keymap.set('n', '<leader>wh', '<c-w>s', opts)
vim.keymap.set('n', '<leader>wv', '<c-w>v', opts)
vim.keymap.set('n', '<leader>w=', '<c-w>=', opts)
vim.keymap.set('n', '<leader>wq', '<c-w>q', opts)
vim.keymap.set('n', '<leader>tn', ':tabnew<cr>', opts)
vim.keymap.set('n', '<leader>tq', ':tabclose<cr>', opts)
vim.keymap.set('n', 'L', ':tabnext<cr>', opts)
vim.keymap.set('n', 'H', ':tabprevious<cr>', opts)

-- Visual mode mappings
vim.keymap.set('v', '.', ':norm .<cr>', { desc = 'repeat last normal mode command' })
vim.keymap.set('v', 'q', ':norm @q<cr>', { desc = 'repeat q macro' })

-- Normal and Visual mode mappings
local modes = { 'n', 'v' }
vim.keymap.set(modes, '<leader>p', '"+p', { desc = 'paste from clipboard' })
vim.keymap.set(modes, '<leader>d', '"_d', { desc = 'delete without yanking' })
vim.keymap.set(modes, '<leader>D', '"_D', { desc = 'delete without yanking' })
vim.keymap.set(modes, '<leader>y', '"+y', { desc = 'yank to clipboard' })
vim.keymap.set(modes, '<leader>Y', '"+Y', { desc = 'yank to global clipboard' })

-- -- File explorer
vim.keymap.set('n', '<leader>ee', '<cmd>NvimTreeToggle<CR>', { desc = 'Toggle file explorer' })
vim.keymap.set('n', '<leader>ef', '<cmd>NvimTreeFindFileToggle<CR>', { desc = 'Toggle file explorer on current file' })
vim.keymap.set('n', '<leader>ec', '<cmd>NvimTreeCollapse<CR>', { desc = 'Collapse file explorer' })
vim.keymap.set('n', '<leader>er', '<cmd>NvimTreeRefresh<CR>', { desc = 'Refresh file explorer' })

-- Telescope finder
vim.keymap.set('n', '<leader>f<space>', '<cmd>Telescope buffers<cr>', { desc = 'buffers' })
vim.keymap.set('n', '<leader>fM', '<cmd>Telescope man_pages<cr>', { desc = 'Man pages' })
vim.keymap.set('n', '<leader>fb', '<cmd>Telescope current_buffer_fuzzy_find<cr>', { desc = 'buffer fuzzy find' })
vim.keymap.set('n', '<leader>fgc', '<cmd>Telescope git_commits<cr>', { desc = 'git commits' })
vim.keymap.set('n', '<leader>fd', '<cmd>Telescope buffers<cr>', { desc = 'buffers' })
vim.keymap.set('n', '<leader>ff', '<cmd>Telescope find_files<cr>', { desc = 'files' })
vim.keymap.set('n', '<leader>fs', '<cmd>Telescope live_grep<cr>', { desc = 'grep' })
vim.keymap.set('n', '<leader>fhh', '<cmd>Telescope help_tags<cr>', { desc = 'help' })
vim.keymap.set('n', '<leader>fj', '<cmd>Telescope jumplist<cr>', { desc = 'jumplist' })
vim.keymap.set('n', '<leader>fk', '<cmd>Telescope keymaps<cr>', { desc = 'keymaps' })
vim.keymap.set('n', '<leader>fl', '<cmd>Telescope loclist<cr>', { desc = 'loclist' })
vim.keymap.set('n', '<leader>fm', '<cmd>Telescope marks<cr>', { desc = 'marks' })
vim.keymap.set('n', '<leader>fq', '<cmd>Telescope quickfix<cr>', { desc = 'quickfix' })
vim.keymap.set('n', '<leader>fh', '<cmd>Telescope git_signs<cr>', { desc = 'git_signs' })
vim.keymap.set('n', '<leader>fx', '<cmd>Telescope diagnostics<cr>', { desc = 'git_signs' })
vim.keymap.set('n', '<leader>fc', '<cmd>Telescope grep_string<cr>', { desc = 'current word' })
vim.keymap.set('v', '<leader>fc', '<cmd>Telescope grep_string<cr>', { desc = 'current word (visual)' })

-- Git commands
vim.keymap.set('n', '<leader>gbb', ':GitBlameToggle<cr>', { desc = 'blame toggle virtual text' })
vim.keymap.set('n', '<leader>gbc', ':GitBlameCopyCommitURL<cr>', { desc = 'copy' })
vim.keymap.set('n', '<leader>gbo', ':GitBlameOpenCommitURL<cr>', { desc = 'open' })
vim.keymap.set('n', '<leader>gc', ':GitConflictRefresh<cr>', { desc = 'conflict' })
vim.keymap.set('n', '<leader>gs', ':Gitsigns<cr>', { desc = 'git signs' })
vim.keymap.set('n', '<leader>gwc', ":lua require('telescope').extensions.git_worktree.create_git_worktree()<cr>", { desc = 'worktree create' })
vim.keymap.set('n', '<leader>gws', ":lua require('telescope').extensions.git_worktree.git_worktrees()<cr>", { desc = 'worktree switch' })

-- LSP related
vim.keymap.set('n', '<leader>la', vim.lsp.buf.code_action, { desc = 'code action' })
vim.keymap.set('v', '<leader>la', vim.lsp.buf.code_action, { desc = 'code action' })
vim.keymap.set('n', '<leader>ldd', function()
  vim.diagnostic.enable(false)
end, { desc = 'disable diagnostics' })
vim.keymap.set('n', '<leader>lde', vim.diagnostic.enable, { desc = 'enable diagnostics' })
vim.keymap.set('n', '<leader>le', vim.diagnostic.open_float, { desc = 'show hover error' })

-- Quickfix list
vim.keymap.set('n', ']q', '<cmd>cnext<cr>')
vim.keymap.set('n', '[q', '<cmd>cprev<cr>')
vim.keymap.set('n', '<leader>q9', '<cmd>cfirst<cr>')
vim.keymap.set('n', '<leader>q1', '<cmd>clast<cr>')
vim.keymap.set('n', '<leader>qo', '<cmd>copen<cr>')
vim.keymap.set('n', '<leader>qq', '<cmd>cclose<cr>')

-- Search and replace
vim.keymap.set('n', '<leader>sa', ':%s/')
vim.keymap.set('v', '<leader>sv', ':s/')
vim.keymap.set('n', '<leader>sq', ':cdo s/')

-- Vim specific
vim.keymap.set('n', '<leader>vc', ':Telescope colorscheme<cr>', { desc = 'colortheme' })
vim.keymap.set('n', '<leader>vh', ':execute "h " . expand("<cword>")<cr>', { desc = 'vim help for current word' })
vim.keymap.set('n', '<leader>vl', ':Lazy<cr>', { desc = 'lazy package manager' })
vim.keymap.set('n', '<leader>vi', ':LspInfo<cr>', { desc = 'LspInfo' })
vim.keymap.set('n', '<leader>vc', ':ConformInfo<cr>', { desc = 'LspInfo' })
vim.keymap.set('n', '<leader>vm', ':Mason<cr>', { desc = 'mason software installer' })
vim.keymap.set('n', '<leader>vs', ':e $MYVIMRC | :cd %:p:h | split . | wincmd k<cr>', { desc = 'settings, edit vimrc' })
vim.keymap.set('n', '<leader>vt', toggle_light_dark_theme, { desc = 'toggle light/dark theme' })
-- vim.keymap.set('n', '<leader>xx', ':w<cr>:source %<cr>', { desc = 'source %' })

-- Inlay Hints
vim.keymap.set('n', '<leader>ki', function()
  vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
end, { desc = 'enable inlay hints' })

-- COPILOT

-- Quick chat with Copilot
vim.keymap.set('n', '<leader>ccq', function()
  local input = vim.fn.input 'Quick Chat: '
  if input ~= '' then
    require('CopilotChat').ask(input, { selection = require('CopilotChat.select').buffer })
  end
end, { desc = 'CopilotChat - Quick chat' })

-- Show prompts actions with telescope
vim.keymap.set('n', '<leader>ccp', function()
  local actions = require 'CopilotChat.actions'
  require('CopilotChat.integrations.telescope').pick(actions.prompt_actions())
end, { desc = 'CopilotChat - prompt actions' })

-- Open Copilot Chat with Ctrl+p
vim.keymap.set('n', '<C-p>', function()
  require('CopilotChat').toggle()
end, { desc = 'Toggle CopilotChat' })

vim.keymap.set('v', '<C-p>', function()
  require('CopilotChat').toggle()
end, { desc = 'Toggle CopilotChat' })

vim.keymap.set('n', '<leader>ccr', function()
  require('CopilotChat').reset()
end, { desc = 'Reset CopilotChat' })

vim.keymap.set('n', '<leader>ccm', function()
  require('CopilotChat').select_model()
end, { desc = 'CopilotChat Models' })

-- Show error under cursor
vim.keymap.set('n', '<leader>le', function()
  require('pretty-ts-errors').show_formatted_error()
end, { desc = 'Show TS error' })

-- Show all errors in file
vim.keymap.set('n', '<leader>lE', function()
  require('pretty-ts-errors').open_all_errors()
end, { desc = 'Show all TS errors' })

-- Toggle auto-display
vim.keymap.set('n', '<leader>leo', function()
  require('pretty-ts-errors').toggle_auto_open()
end, { desc = 'Toggle TS error auto-display' })
vim.keymap.set('', '<C-z>', '<Nop>')

-- Lsp

local hover = function()
  vim.lsp.buf.hover { border = 'rounded' }
end

vim.keymap.set('n', 'gS', vim.lsp.buf.document_symbol, { desc = '[g]o so [S]ymbols' })
-- LSP Keymaps
vim.keymap.set('n', 'gS', vim.lsp.buf.document_symbol, { desc = '[g]o so [S]ymbols' })
vim.keymap.set('n', 'gD', vim.lsp.buf.type_definition, { desc = '[g]o to type [D]efinition' })
vim.keymap.set('n', 'gd', vim.lsp.buf.definition, { desc = '[g]o to [d]efinition' })
vim.keymap.set('n', 'K', hover, { desc = '[K] hover documentation' })
vim.keymap.set('n', 'gh', vim.lsp.buf.signature_help, { desc = '[g]o to signature [h]elp' })
vim.keymap.set('n', 'gI', vim.lsp.buf.implementation, { desc = '[g]o to [I]mplementation' })
vim.keymap.set('n', 'gr', vim.lsp.buf.references, { desc = '[g]o to [r]eferences' })

vim.keymap.set('n', '[d', function()
  vim.diagnostic.jump { count = -1, float = true, severity = { min = vim.diagnostic.severity.HINT } }
end, { desc = 'previous [d]iagnostic' })

vim.keymap.set('n', ']d', function()
  vim.diagnostic.jump { count = 1, float = true, severity = { min = vim.diagnostic.severity.HINT } }
end, { desc = 'next [d]iagnostic' })

-- vim.keymap.set('n', '<leader>ll', vim.lsp.codelens.run, { desc = '[l]ens run' })
vim.keymap.set('n', '<leader>lR', function()
  return ':IncRename ' .. vim.fn.expand '<cword>'
end, { expr = true, desc = '[l]sp [R]ename' })
vim.keymap.set('n', '<leader>lf', '<cmd>lua require("conform").format()<cr>', { desc = '[l]sp [f]ormat' })
vim.keymap.set('v', '<leader>lf', '<cmd>lua require("conform").format()<cr>', { desc = '[l]sp [f]ormat' })

-- My mappings
vim.keymap.set('n', '<leader>ld', vim.diagnostic.open_float, { desc = 'open [d]iagnostics' })
vim.keymap.set('v', '<leader>ld', vim.diagnostic.open_float, { desc = 'open [d]iagnostics' })
vim.keymap.set('v', '<leader>ld', vim.diagnostic.open_float, { desc = 'open [d]iagnostics' })

-- fold
vim.keymap.set('n', 'z,', function()
  vim.opt.foldlevel = 99
end, { desc = 'open [d]iagnostics' })
vim.keymap.set('n', 'z.', function()
  vim.opt.foldlevel = 0
end, { desc = 'open [d]iagnostics' })

local current = 'ts_go'

local function toggle_ts()
  if current == 'ts_ls' then
    vim.cmd 'LspStop ts_ls'
    vim.cmd 'LspStart tsgo'
    current = 'tsgo'
    print 'Using tsgo'
  else
    vim.cmd 'LspStop tsgo'
    vim.cmd 'LspStart ts_ls'
    current = 'ts_ls'
    print 'Using ts_ls'
  end
end

vim.keymap.set('n', '<leader>tt', toggle_ts)
