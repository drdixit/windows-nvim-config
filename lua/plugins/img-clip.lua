require("img-clip").setup({
  default = {
    dir_path = "screenshots",
    file_name = "%Y-%m-%d-%H-%M-%S",
    use_absolute_path = false,
    prompt_for_file_name = false,
  },
  filetypes = {
    codecompanion = {
      prompt_for_file_name = false,
      template = "[Image]($FILE_PATH)",
      use_absolute_path = true,
    },
  },
})

vim.keymap.set("n", "<leader>pi", "<cmd>PasteImage<cr>", {
  desc = "Paste image from clipboard",
})

