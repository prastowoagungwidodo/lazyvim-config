return {
  "folke/snacks.nvim",
  ---@module 'snacks'
  ---@type snacks.Config
  opts = {
    ---@class snacks.scroll.Config
    scroll = {
      animate = {
        duration = { step = 15, total = 250 },
        -- easing = "linear",
        easing = "inOutCubic",
      },
      -- faster animation when repeating scroll after delay
      animate_repeat = {
        delay = 100, -- delay in ms before using the repeat animation
        duration = { step = 5, total = 50 },
        easing = "inOutCubic",
      },
      -- what buffers to animate
      filter = function(buf)
        return vim.g.snacks_scroll ~= false and vim.b[buf].snacks_scroll ~= false and vim.bo[buf].buftype ~= "terminal"
      end, -- refer to the configuration section below
    },
    ---@class snacks.indent.Config
    indent = {
      enabled = true,
      indent = {
        char = "┊",
      },
    },
  },
}
