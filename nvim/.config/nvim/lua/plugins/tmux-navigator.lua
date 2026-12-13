-- Seamless navigation between Vim splits and tmux panes with <M-hjkl>.
-- Must disable the plugin's default <C-hjkl> maps BEFORE it loads.
vim.g.tmux_navigator_no_mappings = 1

vim.pack.add({
  { src = "https://github.com/christoomey/vim-tmux-navigator" },
})

vim.keymap.set("n", "<M-h>", "<cmd>TmuxNavigateLeft<cr>", { desc = "Nav Left (win/tmux)" })
vim.keymap.set("n", "<M-j>", "<cmd>TmuxNavigateDown<cr>", { desc = "Nav Down (win/tmux)" })
vim.keymap.set("n", "<M-k>", "<cmd>TmuxNavigateUp<cr>", { desc = "Nav Up (win/tmux)" })
vim.keymap.set("n", "<M-l>", "<cmd>TmuxNavigateRight<cr>", { desc = "Nav Right (win/tmux)" })
