return {
  {
    "folke/tokyonight.nvim",
    opts = {
      transparent = false,
      style = "moon",
      styles = {
        sidebars = "normal",
        floats = "normal",
      },
      on_highlights = function(hl, c)
        hl.WinSeparator = { fg = c.bg_highlight, bg = "NONE" }
        hl.CopilotChatSeparator = { fg = c.bg_highlight, bg = "NONE" }
      end,
    },
  },
}
