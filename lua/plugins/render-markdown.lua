require("render-markdown").setup({
  file_types = { "markdown", "codecompanion", "AgenticChat", "AgenticInput" },
  latex = { enabled = false },
  anti_conceal = {
    enabled = false,
  },
  link = {
    enabled = true,
  },
   win_options = {
    conceallevel = {
      default = 0,
      rendered = 3,
    },
    concealcursor = {
      default = "",
      rendered = "",
    },
  },
})

vim.keymap.set("n", "<leader>mt", "<cmd>RenderMarkdown toggle<CR>", {
    desc = "Toggle Markdown rendering",
})
