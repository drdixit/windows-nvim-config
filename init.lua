require('options')

-- For Updating Plugins use this
-- :lua vim.pack.update()

vim.pack.add({
  'https://github.com/nvim-tree/nvim-web-devicons.git',
  'https://github.com/folke/tokyonight.nvim',
  -- This repository was archived by the owner on Apr 4, 2026. It is now read-only.
  -- so look out for treesitter this config might not work for you
  { src='https://github.com/nvim-treesitter/nvim-treesitter', version='main' },
  'https://github.com/lewis6991/gitsigns.nvim',
  'https://github.com/nvim-lualine/lualine.nvim',
  'https://github.com/nvim-lua/plenary.nvim',
  'https://github.com/nvim-telescope/telescope.nvim',
  'https://github.com/nvim-telescope/telescope-fzf-native.nvim',
  'https://github.com/nvim-telescope/telescope-ui-select.nvim',
  'https://github.com/j-hui/fidget.nvim',
  {
    src = 'https://github.com/saghen/blink.cmp',
    version = vim.version.range('1.0'),
  },
  {
    src = 'https://github.com/nickjvandyke/opencode.nvim',
    version = 'v0.7.0',
  },
  {
    src = 'https://github.com/nvim-mini/mini.nvim',
    branch = 'stable'
  },
})

require('plugins.tokyonight')
require('nvim-treesitter.config').setup({
  ensure_installed = { 'dart' },
  auto_install = true,
  highlight = { enable = true },
  indent = {
    enable = true,
    disable = { 'dart' },
  }
})
require('plugins.gitsigns')
require('plugins.lualine')
require('fidget').setup({})
require('plugins.telescope')
require('plugins.blink')
require('plugins.opencode')
require('mini.pairs').setup()

-- You have to manually build fzfnative using :BuildFzfNative command this works on windows
vim.api.nvim_create_user_command('BuildFzfNative', function()
  local data = vim.fn.stdpath('data')
  local path = data .. '/site/pack/core/opt/telescope-fzf-native.nvim'
  vim.system({
    'cmd', '/C',
    'cmake -S . -B build -DCMAKE_BUILD_TYPE=Release && cmake --build build --config Release && cmake --install build --prefix build',
  }, { cwd = path }):wait()
  print('telescope-fzf-native built; check build/libfzf.dll')
end, {})

vim.lsp.enable('dartls')
vim.lsp.enable('gopls')


-- Dart Specific Stuff
vim.api.nvim_create_autocmd('FileType', {
  pattern = 'dart',
  callback = function()
    vim.opt_local.smartindent = true
  end,
})

vim.keymap.set('n', '<leader>rd', function()
  local file = vim.fn.expand('%')
  vim.cmd(':w')
  vim.cmd('split | terminal dart run ' .. file)
  vim.cmd('startinsert')
  -- Auto-resize terminal
  vim.cmd('resize 15')
end, { desc = 'Run Dart file' })
