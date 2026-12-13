-- Go tooling (gopls is configured in lsp.lua; go.nvim adds extra commands like
-- :GoTest, :GoIfErr, struct-tag helpers, etc.).
-- After install, fetch its binaries once with:
--   :lua require("go.install").update_all_sync()
vim.pack.add({
  { src = "https://github.com/ray-x/go.nvim" },
  { src = "https://github.com/ray-x/guihua.lua" },
  { src = "https://github.com/neovim/nvim-lspconfig" },
})

require("go").setup()
