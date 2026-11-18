require("snacks").setup({
  input = { enabled = true },
  picker = {
    enabled = true,
    limit_live = math.huge,
  },
  notifier = { enabled = true },
})

-- Snacks Picker keymaps
local picker = Snacks.picker

-- Search keymaps
vim.keymap.set('n', '<leader>sh', picker.help, {
  desc = '[S]earch [H]elp',
})

vim.keymap.set('n', '<leader>sk', picker.keymaps, {
  desc = '[S]earch [K]eymaps',
})

vim.keymap.set('n', '<leader>sf', picker.files, {
  desc = '[S]earch [F]iles',
})

-- Show all available pickers
vim.keymap.set('n', '<leader>ss', function()
  picker()
end, {
  desc = '[S]earch [S]elect Picker',
})

-- Search current word or visual selection
vim.keymap.set({ 'n', 'x' }, '<leader>sw', picker.grep_word, {
  desc = '[S]earch current [W]ord',
})

-- Search entire project using ripgrep (unlimited results)
vim.keymap.set('n', '<leader>sg', function()
  picker.grep({
    limit_live = math.huge,
  })
end, {
  desc = '[S]earch by [G]rep',
})

-- Search diagnostics
vim.keymap.set('n', '<leader>sd', picker.diagnostics, {
  desc = '[S]earch [D]iagnostics',
})

-- Resume previous picker
vim.keymap.set('n', '<leader>sr', picker.resume, {
  desc = '[S]earch [R]esume',
})

-- Recent files
vim.keymap.set('n', '<leader>s.', picker.recent, {
  desc = '[S]earch Recent Files',
})

-- Commands
vim.keymap.set('n', '<leader>sc', picker.commands, {
  desc = '[S]earch [C]ommands',
})

-- Buffers
vim.keymap.set('n', '<leader><leader>', picker.buffers, {
  desc = '[ ] Find existing buffers',
})

-- Search current buffer
vim.keymap.set('n', '<leader>/', function()
  picker.lines({
    preview = 'none',
  })
end, {
  desc = '[/] Fuzzily search in current buffer',
})

-- Search open buffers
vim.keymap.set('n', '<leader>s/', picker.grep_buffers, {
  desc = '[S]earch [/] in Open Files',
})

-- Search Neovim configuration
vim.keymap.set('n', '<leader>sn', function()
  picker.files({
    cwd = vim.fn.stdpath('config'),
  })
end, {
  desc = '[S]earch [N]eovim files',
})

-- Search everything, including hidden and ignored files
vim.keymap.set('n', '<leader>sG', function()
  Snacks.picker.grep({
    hidden = true,
    ignored = true,
    limit_live = math.huge,
  })
end, {
  desc = '[S]earch [G]rep All Files',
})

-- LSP keymaps
local group = vim.api.nvim_create_augroup('snacks-lsp-attach', {
  clear = true,
})

vim.api.nvim_create_autocmd('LspAttach', {
  group = group,

  callback = function(event)
    local buf = event.buf

    -- Find references
    vim.keymap.set('n', 'grr', picker.lsp_references, {
      buffer = buf,
      desc = '[G]oto [R]eferences',
    })

    -- Implementations
    vim.keymap.set('n', 'gri', picker.lsp_implementations, {
      buffer = buf,
      desc = '[G]oto [I]mplementation',
    })

    -- Definitions
    vim.keymap.set('n', 'grd', picker.lsp_definitions, {
      buffer = buf,
      desc = '[G]oto [D]efinition',
    })

    -- Document symbols
    vim.keymap.set('n', 'gO', picker.lsp_symbols, {
      buffer = buf,
      desc = 'Open Document Symbols',
    })

    -- Workspace symbols
    vim.keymap.set('n', 'gW', picker.lsp_workspace_symbols, {
      buffer = buf,
      desc = 'Open Workspace Symbols',
    })

    -- Type definitions
    vim.keymap.set('n', 'grt', picker.lsp_type_definitions, {
      buffer = buf,
      desc = '[G]oto [T]ype Definition',
    })
  end,
})

