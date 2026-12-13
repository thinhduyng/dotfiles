-- Colorschemes + a cycler on <leader>nt.

vim.pack.add({
  { src = "https://github.com/folke/tokyonight.nvim" },
  { src = "https://github.com/catppuccin/nvim", name = "catppuccin" },
  { src = "https://github.com/rose-pine/neovim", name = "rose-pine" },
  { src = "https://github.com/alligator/accent.vim", name = "accent" },
})

require("catppuccin").setup({
  -- flavour = "frappe", -- latte | frappe | macchiato | mocha
  flavour = "macchiato",
  custom_highlights = function(colors)
    return {
      LineNr = { fg = colors.overlay0 },
    }
  end,
})

local themes = {
  "catppuccin",
  "tokyonight",
  "accent",
  "rose-pine",
}

local index = 1
vim.cmd.colorscheme(themes[index])

vim.keymap.set("n", "<leader>nt", function()
  index = index % #themes + 1
  vim.cmd.colorscheme(themes[index])
  vim.notify("Colorscheme: " .. themes[index])
end, { desc = "Next colorscheme" })
