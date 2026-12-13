-- In-buffer markdown rendering. mini.icons is provided by lua/plugins/00-mini.lua.
vim.pack.add({
  { src = "https://github.com/MeanderingProgrammer/render-markdown.nvim" },
})

-- Stock defaults, same as the kunkka reference config. (His config also passed
-- `line_breaks = true`, but that isn't a valid render-markdown option on the
-- current version and errors on open, so it's omitted.)
require("render-markdown").setup({})
