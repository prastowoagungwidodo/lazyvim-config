local bufferline = require("bufferline")

return {
  {
    "akinsho/bufferline.nvim",
    enabled = true,
    opts = {
      options = {
        style_preset = bufferline.style_preset.minimal,
        indicator = {
          style = "none",
          icon = "|",
        },
        color_icons = true,
        -- show_tab_indicators = true,
        themable = true,
        always_show_bufferline = true,
        separator_style = "slant",
        -- Disable offset separator
        offsets = {},
        --   offsets = {
        --     {
        --       filetype = "snacks_layout_box",
        --       highlight = "StatusLine",
        --       separator = true,
        --     },
        --   },
      },
    },
  },
}
