-- Tree-sitter C compiler
vim.env.CC = "gcc"
vim.env.CFLAGS = ""

require('config.options')
require('config.autocmds')
require('config.keymaps')


vim.pack.add({
  { src = 'https://github.com/nvim-tree/nvim-web-devicons' },
  { src = 'https://github.com/folke/tokyonight.nvim' },
  { src = 'https://github.com/lewis6991/gitsigns.nvim' },
  { src = 'https://github.com/nvim-treesitter/nvim-treesitter', version = 'main' },
  { src = 'https://github.com/j-hui/fidget.nvim' },
  { src = 'https://github.com/folke/snacks.nvim' },
  { src = 'https://github.com/saghen/blink.cmp', version = 'v1.10.2' },
  { src = 'https://github.com/nvim-lua/plenary.nvim' },
  { src = 'https://github.com/HakonHarnes/img-clip.nvim' },
  { src = 'https://github.com/meanderingprogrammer/render-markdown.nvim' },
  { src = 'https://www.github.com/olimorris/codecompanion.nvim', version = vim.version.range("^19.0.0") },
  { src = 'https://github.com/projekt0n/github-nvim-theme' },
  { src = 'https://github.com/carlos-algms/agentic.nvim' },
})
-- vim.o.background = "light"
-- vim.cmd.colorscheme("github_light_default")

require('plugins.nvim-web-devicons')
require('plugins.tokyonight')
require('nvim-treesitter').setup({
  install_dir = vim.fn.stdpath('data') .. '/site',
})
require('nvim-treesitter').install({ 'dart', 'markdown', 'markdown_inline', 'yaml', 'html', 'latex', })
require('plugins.gitsigns')
require('plugins.fidget')
require('plugins.snacks')
require('plugins.blink')
require('plugins.img-clip')
require('plugins.render-markdown')
require('plugins.codecompanion')
require('plugins.agentic-nvim')



vim.lsp.config('*', { root_markers = { '.git' } })
-- vim.lsp.enable({ 'ts_ls' })
vim.lsp.enable({ 'tsc', 'gopls', 'rust_analyzer' })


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

local function pick_colorscheme()
  local themes = {
    { text = "delek (light)", colorscheme = "delek", background = "light" },
    { text = "wildcharm (dark)", colorscheme = "wildcharm", background = "dark" },
    { text = "unokai (dark)", colorscheme = "unokai", background = "dark" },
    { text = "torte (dark)", colorscheme = "torte", background = "dark" },
    { text = "ron (dark)", colorscheme = "ron", background = "dark" },
    { text = "retrobox (dark)", colorscheme = "retrobox", background = "dark" },
    { text = "quiet (dark)", colorscheme = "quiet", background = "dark" },
    { text = "murphy (dark)", colorscheme = "murphy", background = "dark" },
    { text = "lunaperche (dark)", colorscheme = "lunaperche", background = "dark" },
    { text = "habamax (dark)", colorscheme = "habamax", background = "dark" },
    { text = "industry (dark)", colorscheme = "industry", background = "dark" },
  }

  local original = {
    colorscheme = vim.g.colors_name or "default",
    background = vim.o.background,
  }

  local confirmed = false

  local function apply(item)
    vim.o.background = item.background
    vim.cmd.colorscheme(item.colorscheme)
  end

  Snacks.picker.pick({
    title = "Colorschemes",
    items = themes,
    format = "text",
    preview = "none",

    -- Live preview while navigating
    on_change = function(_, item)
      if item then
        apply(item)
      end
    end,

    -- Keep selected theme
    confirm = function(picker, item)
      if item then
        apply(item)
        confirmed = true
      end
      picker:close()
    end,

    -- Restore previous theme when cancelled
    on_close = function()
      if not confirmed then
        vim.o.background = original.background
        pcall(vim.cmd.colorscheme, original.colorscheme)
      end
    end,
  })
end

vim.keymap.set("n", "<leader>uc", pick_colorscheme, {
  desc = "Pick colorscheme",
})

local function pack_clean()
  local unused = vim.iter(vim.pack.get())
    :filter(function(plugin)
      return not plugin.active
    end)
    :map(function(plugin)
      return plugin.spec.name
    end)
    :totable()

  if #unused == 0 then
    print("No unused plugins.")
    return
  end

  vim.ui.select(
    { "Yes, remove " .. #unused .. " plugins", "Cancel" },
    { prompt = table.concat(unused, ", ") },
    function(choice)
      if choice == "Yes, remove " .. #unused .. " plugins" then
        vim.pack.del(unused)
      end
    end
  )
end

vim.keymap.set("n", "<leader>pc", pack_clean, {
  desc = "Clean unused plugins",
})

vim.api.nvim_create_autocmd("FileType", {
    pattern = { "go", "gomod", "gosum", "gowork" },
    callback = function(args)
        vim.treesitter.start(args.buf)
    end,
})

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

vim.keymap.set('n', '<leader>rg', function()
  local file = vim.fn.expand('%')
  vim.cmd('write')
  vim.cmd('split | terminal go run ' .. vim.fn.shellescape(file))
  vim.cmd('startinsert')
  vim.cmd('resize 15')
end, { desc = 'Run Go file' })

-- vim.keymap.set('n', '<leader>rg', function()
--   vim.cmd('write')
--   vim.cmd('split | terminal go run .')
--   vim.cmd('startinsert')
--   vim.cmd('resize 15')
-- end, { desc = 'Run Go project' })

vim.keymap.set('n', '<leader>rr', function()
  local file = vim.fn.expand('%:p')
  local output = vim.fn.expand('%:p:r') .. '.exe'
  vim.cmd('write')
  vim.cmd('split | terminal rustc ' .. vim.fn.shellescape(file) .. ' -o ' .. vim.fn.shellescape(output) .. ' && ' .. vim.fn.shellescape(output))
  vim.cmd('startinsert')
  vim.cmd('resize 15')
end, { desc = 'Run Rust file' })

-- vim.keymap.set('n', '<leader>rp', function()
--   vim.cmd('write')
--   vim.cmd('split | terminal cargo run')
--   vim.cmd('startinsert')
--   vim.cmd('resize 15')
-- end, { desc = 'Run Rust project' })
