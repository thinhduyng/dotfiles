-- nvim-treesitter `main` branch (the actively-maintained rewrite for Neovim
-- 0.11+). The old `master` branch's query predicates crash on 0.13 nightly
-- during injection parsing. `main` has a different API: parsers are installed
-- via require("nvim-treesitter").install(), and highlighting/indent are NOT
-- auto-enabled — we start them per-buffer below.
vim.pack.add({
  { src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },
})

require("nvim-treesitter").setup()

local ensure = {
  "c",
  "cpp",
  "cmake",
  "lua",
  "vim",
  "vimdoc",
  "query",
  "javascript",
  "typescript",
  "tsx",
  "html",
  "css",
  "go",
  "gomod",
  "gowork",
  "gosum",
  "java",
  "json",
  "yaml",
  "toml",
  "markdown",
  "markdown_inline",
  "bash",
  "python",
  "rust",
  "http",
}

-- Install any missing parsers (async, no-op for already-installed ones).
pcall(function()
  require("nvim-treesitter").install(ensure)
end)

-- Enable treesitter highlighting per buffer (main branch does not do this
-- automatically). Falls back silently to no highlighting if a parser isn't
-- installed yet.
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("treesitter_start", { clear = true }),
  callback = function(ev)
    local lang = vim.treesitter.language.get_lang(vim.bo[ev.buf].filetype)
    if not lang then
      return
    end
    local ok, added = pcall(vim.treesitter.language.add, lang)
    if ok and added then
      pcall(vim.treesitter.start, ev.buf, lang)
    end
  end,
})
