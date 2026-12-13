vim.pack.add({
  { src = "https://github.com/mbbill/undotree" },
})

vim.keymap.set("n", "<leader>ut", vim.cmd.UndotreeToggle, { desc = "Undotree Toggle" })
vim.keymap.set("n", "<leader>uf", vim.cmd.UndotreeFocus, { desc = "Undotree Focus" })
