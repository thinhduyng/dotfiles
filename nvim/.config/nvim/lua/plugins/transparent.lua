vim.pack.add({
  { src = "https://github.com/xiyaowong/transparent.nvim" },
})

require("transparent").setup({
  enable = true,
  extra_groups = {
    "Normal",
    "NormalNC",
    "TelescopeBorder",
    "FzfLuaBorder",
    "FzfLuaNormal",
    "FzfLuaTitle",
    "FzfLuaPreviewBorder",
    "FzfLuaPreviewNormal",
    "FzfLuaPreviewTitle",
  },
})

-- NOTE: intentionally NOT clearing the "lualine" prefix — that would strip the
-- statusline's section backgrounds and flatten it into plain text.

vim.cmd("highlight Normal guibg=NONE")
vim.cmd("highlight NormalNC guibg=NONE")
vim.cmd("highlight CursorLine guibg=NONE")
