-- Note: Neovim has built-in `gc`/`gcc` commenting since 0.10. Comment.nvim is
-- kept to match the reference config and for its extra text-objects/behaviour.
vim.pack.add({
  { src = "https://github.com/numToStr/Comment.nvim" },
})

require("Comment").setup()
