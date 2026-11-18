local agy = vim.fn.exepath("agy")

if agy == "" then
  vim.notify("agy.exe not found in PATH", vim.log.levels.ERROR)
  agy = "agy"
end

require("agentic").setup({
  provider = "antigravity",
  acp_providers = {
    antigravity = {
      name = "Google Antigravity",
      command = agy,
      args = { "acp" },
    },
  },
  -- Keep tool calls collapsed
  folding = {
    tool_calls = {
      enabled = true,
      threshold = 0,
      fold_on_error = true,
    },
  },
  -- Short tool descriptions
  tool_calls = {
    title = {
      max_length = 20,
      truncate_title_kinds = {
        "execute",
        "think",
        "SubAgent",
        "fetch",
        "search",
      },
    },
  },
  -- Minimal headers
  headers = {
    chat = {
      title = "Antigravity",
      suffix = "",
    },
  },
})

vim.keymap.set("n", "<leader>aa", function()
  require("agentic").toggle()
end, { desc = "Toggle Antigravity" })

vim.keymap.set("n", "<leader>ar", function()
  require("agentic").rotate_layout()
end, { desc = "Rotate AI layout" })

vim.keymap.set("n", "<leader>ac", function()
  require("agentic").stop_generation()
end, { desc = "Stop AI generation" })

vim.keymap.set("v", "<leader>as", function()
  require("agentic").add_selection()
end, { desc = "Send selection to Agentic" })

vim.keymap.set({ "n", "v" }, "<leader>aa", function()
  require("agentic").add_selection_or_file_to_context()
end, { desc = "Send code/file to Agentic" })
