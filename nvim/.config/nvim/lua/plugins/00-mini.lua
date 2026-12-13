vim.pack.add({
  { src = "https://github.com/nvim-mini/mini.nvim", name = "mini" },
})

require("mini.pairs").setup()
require("mini.ai").setup()
require("mini.cursorword").setup()

require("mini.indentscope").setup({
  symbol = "│",
  draw = {
    delay = 10,
    animation = require("mini.indentscope").gen_animation.linear({
      duration = 15,
      unit = "step",
      easing = "out",
    }),
  },
})

require("mini.trailspace").setup()

require("mini.sessions").setup({
  autoread = true,
  autowrite = true,
  file = ".session",
  force = { read = false, write = true, delete = true },
})

require("mini.surround").setup()

-- Keep Alt-h/j/k/l available for vim-tmux-navigator. Only move selections
-- vertically with J/K; the existing leader mappings handle whole lines.
require("mini.move").setup({
  mappings = {
    left = "",
    right = "",
    down = "J",
    up = "K",
    line_left = "",
    line_right = "",
    line_down = "",
    line_up = "",
  },
})

require("mini.icons").setup({ style = "glyphs" })

local animate = require("mini.animate")
animate.setup({
  cursor = {
    -- Kitty provides the native GPU-rendered cursor trail.
    enable = false,
  },
  scroll = {
    timing = animate.gen_timing.linear({ duration = 100, unit = "total" }),
    subscroll = animate.gen_subscroll.equal({ max_output_steps = 60 }),
  },
})
