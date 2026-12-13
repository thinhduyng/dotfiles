-- Present markdown files as slides (:PresentStart).
vim.pack.add({
  { src = "https://github.com/tjdevries/present.nvim" },
})

require("present").setup({
  options = {
    syntax = {
      comment = "%%",
      stop = "<!%-%-%s*stop%s*%-%->",
    },
    executors = {},
  },
})
