vim.g.opencode_opts = {
  -- Your configuration, if any; goto definition on the type or field for details
   server = {
    url = "http://127.0.0.1:4096",
  },
}

vim.o.autoread = true -- Required for `opts.events.reload`

-- Recommended/example keymaps
vim.keymap.set({ "n", "x" }, "<leader>oa", function() require("opencode").ask("@this: ", { submit = true }) end,
  { desc = "Ask opencode…" })
vim.keymap.set({ "n", "x" }, "<leader>ox", function() require("opencode").select() end,
  { desc = "Execute opencode action…" })
