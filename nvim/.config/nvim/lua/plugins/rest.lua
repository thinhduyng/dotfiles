-- HTTP client for .http / .rest files.
vim.pack.add({
  { src = "https://github.com/mistweaverco/kulala.nvim" },
})

require("kulala").setup({
  global_keymaps = false,
  global_keymaps_prefix = "<leader>K",
  kulala_keymaps_prefix = "",
})

vim.keymap.set("n", "<leader>Kt", function()
  require("kulala").run()
end, { desc = "Kulala: send request" })
vim.keymap.set("n", "<leader>Ka", function()
  require("kulala").run_all()
end, { desc = "Kulala: send all requests" })
vim.keymap.set("n", "<leader>Ko", function()
  require("kulala").scratchpad()
end, { desc = "Kulala: scratchpad" })
