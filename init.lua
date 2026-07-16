require('config.options')
vim.filetype.add({
  extension = {
    gotmpl = "gotmpl",
    tmpl = "gotmpl",
    tpl = "gotmpl",
  },
  pattern = {
    [".*%.gohtml"] = "gotmpl",
    [".*%.html%.tmpl"] = "gotmpl",
    [".*%.yaml%.tmpl"] = "gotmpl",
    [".*%.yml%.tmpl"] = "gotmpl",
  },
})
require('config.autocmds')
require('config.keymaps')

vim.pack.add({
  { src = 'https://github.com/nvim-tree/nvim-web-devicons' },
  { src = 'https://github.com/folke/tokyonight.nvim' },
  { src = 'https://github.com/lewis6991/gitsigns.nvim' },
  'https://github.com/nvim-lua/plenary.nvim',
  'https://github.com/nvim-telescope/telescope.nvim',
  'https://github.com/nvim-telescope/telescope-fzf-native.nvim',
  'https://github.com/nvim-telescope/telescope-ui-select.nvim',
  { src = 'https://github.com/j-hui/fidget.nvim' },
  -- { src = 'https://github.com/ibhagwan/fzf-lua' },
  { src = "https://github.com/folke/snacks.nvim" },
  { src = 'https://github.com/saghen/blink.cmp', version = 'v1.10.2' },
  {
    src = "https://github.com/nickjvandyke/opencode.nvim",
    version = vim.version.range("*"), -- Latest stable release
  },
  -- This repository was archived by the owner on Apr 4, 2026. It is now read-only.
  -- so look out for treesitter this config might not work for you
  { src = 'https://github.com/nvim-treesitter/nvim-treesitter', version = 'main' },
})

require('plugins.nvim-web-devicons')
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
-- require('plugins.fzf-lua')
require('plugins.fidget')
require('plugins.telescope')
require("snacks").setup({
  input = { enabled = true },
  picker = { enabled = true },
  notifier = { enabled = true },
})
require('plugins.opencode')
require('plugins.blink')

vim.lsp.config('*', { root_markers = { '.git' } })
vim.lsp.enable({ 'dartls', 'lua_ls', 'ts_ls', 'gopls' })

-- Diagnostic Config & Keymaps
-- See :help vim.diagnostic.Opts
vim.diagnostic.config {
  update_in_insert = false,
  severity_sort = true,
  float = { border = 'rounded', source = 'if_many' },
  underline = { severity = { min = vim.diagnostic.severity.WARN } },
  -- Can switch between these as you prefer
  virtual_text = true,   -- Text shows up at the end of the line
  virtual_lines = false, -- Text shows up underneath the line, with virtual lines
  -- Auto open the float, so you can easily read the errors when jumping with `[d` and `]d`
  jump = { float = true },
}

-- Native LSP capabilities
-- local capabilities = vim.lsp.protocol.make_client_capabilities()
-- vim.lsp.config('*', {
--   capabilities = capabilities
-- })

require('vim._core.ui2').enable({ enable = true })
vim.keymap.set("n", "<leader>f", vim.lsp.buf.format)

vim.keymap.set('n', '<leader>rd', function()
  local file = vim.fn.expand('%')
  vim.cmd(':w')
  vim.cmd('split | terminal dart run ' .. file)
  vim.cmd('startinsert')
  -- Auto-resize terminal
  vim.cmd('resize 15')
end, { desc = 'Run Dart file' })
