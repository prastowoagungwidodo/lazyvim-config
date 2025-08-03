local function left_area()
  return [[AG]]
end
return {
  "nvim-lualine/lualine.nvim",
  opts = {
    options = {
      -- section_separators = { left = "", right = "" },
      -- component_separators = { left = "\\", right = "/" },
      -- section_separators = { right = "", left = "" },
      -- component_separators = { right = "", left = "" },
      section_separators = { left = "", right = "" },
      component_separators = { left = "󰿟", right = "󰿟" },
    },
    tabline = {
      lualine_a = { left_area },
      lualine_b = { "buffers" },
      lualine_c = {},
      lualine_x = {},
      lualine_y = {},
      lualine_z = { "tabs" },
    },
  },
}
