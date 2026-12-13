-- Quick file bookmarks. NOTE: buffer_leader_key = "m" shadows Vim's built-in
-- `m` (set mark) in normal mode. Change it if you rely on marks.
vim.pack.add({
  { src = "https://github.com/otavioschwanck/arrow.nvim" },
})

require("arrow").setup({
  show_icons = true,
  leader_key = "~", -- global bookmarks
  buffer_leader_key = "m", -- per-buffer bookmarks
})
