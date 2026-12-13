-- noice.nvim — replaces the built-in command line / messages UI with floating
-- windows, so the (global) lualine statusline never gets covered when you type
-- `:` or a message prints. This is LazyVim's setup.
--
-- nui.nvim is a hard dependency; nvim-notify is the (optional) notification
-- backend LazyVim uses for the pretty top-right toasts.
vim.pack.add({
  { src = "https://github.com/MunifTanjim/nui.nvim" },
  { src = "https://github.com/rcarriga/nvim-notify" },
  { src = "https://github.com/folke/noice.nvim" },
})

require("notify").setup({
  -- Explicit fallback bg: our theme runs transparent, so Normal has no
  -- background for notify to blend against (silences the "NotifyBackground has
  -- no background color" warning).
  background_colour = "#000000",
  timeout = 3000,
  max_height = function()
    return math.floor(vim.o.lines * 0.75)
  end,
  max_width = function()
    return math.floor(vim.o.columns * 0.75)
  end,
  on_open = function(win)
    vim.api.nvim_win_set_config(win, { zindex = 100 })
  end,
})
vim.notify = require("notify")

require("noice").setup({
  lsp = {
    -- Route LSP hover/signature markdown through noice + treesitter.
    override = {
      ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
      ["vim.lsp.util.stylize_markdown"] = true,
      ["cmp.entry.get_documentation"] = true,
    },
  },
  routes = {
    -- Send "written", undo/redo counts etc. to the small bottom-right view
    -- instead of a full popup.
    {
      filter = {
        event = "msg_show",
        any = {
          { find = "%d+L, %d+B" },
          { find = "; after #%d+" },
          { find = "; before #%d+" },
        },
      },
      view = "mini",
    },
  },
  presets = {
    bottom_search = true, -- classic bottom cmdline for `/` and `?`
    command_palette = true, -- position the cmdline + popupmenu together
    long_message_to_split = true, -- long messages go to a split
    lsp_doc_border = true, -- add a border to hover/signature docs
  },
})
