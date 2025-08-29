-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Fix Node Path for Copilot
vim.env.PATH = "/Users/ag/.nvm/versions/node/v22.15.0/bin:" .. vim.env.PATH

-- Configuration specific to Neovide
if vim.g.neovide then
  vim.keymap.set("n", "<D-s>", ":w<CR>") -- Save
  vim.keymap.set("v", "<D-c>", '"+y') -- Copy
  vim.keymap.set("n", "<D-v>", '"+P') -- Paste normal mode
  vim.keymap.set("v", "<D-v>", '"+P') -- Paste visual mode
  vim.keymap.set("c", "<D-v>", "<C-R>+") -- Paste command mode
  vim.keymap.set("i", "<D-v>", '<ESC>l"+Pli') -- Paste insert mode
  -- Allow clipboard copy paste in neovim
  vim.api.nvim_set_keymap("", "<D-v>", "+p<CR>", { noremap = true, silent = true })
  vim.api.nvim_set_keymap("!", "<D-v>", "<C-R>+", { noremap = true, silent = true })
  vim.api.nvim_set_keymap("t", "<D-v>", "<C-R>+", { noremap = true, silent = true })
  vim.api.nvim_set_keymap("v", "<D-v>", "<C-R>+", { noremap = true, silent = true })

  vim.g.neovide_padding_top = 0
  vim.g.neovide_padding_bottom = 0
  vim.g.neovide_padding_right = 0
  vim.g.neovide_padding_left = 0

  -- vim.opt.linespace = 1

  vim.g.neovide_window_blurred = false
  vim.g.neovide_floating_shadow = false
  vim.g.neovide_floating_z_height = 10
  vim.g.neovide_light_angle_degrees = 20
  vim.g.neovide_light_radius = 4
  vim.g.neovide_floating_blur_amount_x = 20.0
  vim.g.neovide_floating_blur_amount_y = 20.0
  vim.g.neovide_floating_corner_radius = 0.2
  vim.g.neovide_show_border = false

  vim.g.neovide_cursor_vfx_mode = "pixiedust"

  -- Disable neovide animation
  -- vim.g.neovide_position_animation_length = 0
  -- vim.g.neovide_cursor_animation_length = 0.00
  -- vim.g.neovide_cursor_trail_size = 0
  -- vim.g.neovide_cursor_animate_in_insert_mode = false
  -- vim.g.neovide_cursor_animate_command_line = false
  -- vim.g.neovide_scroll_animation_far_lines = 0
  -- vim.g.neovide_scroll_animation_length = 0.00

  -- vim.g.neovide_transparency = 0.9
  -- vim.g.neovide_opacity = 0.9
end

-- Enable postgres LSP
vim.lsp.enable("postgres_lsp")

-- Fix Oxocarbon
-- vim.api.nvim_set_hl(0, "SnacksPickerInput", { bg = "#161616" })
-- vim.api.nvim_set_hl(0, "SnacksPickerTree", { bg = "#161616", fg = "#3c3c3c" })
-- vim.api.nvim_set_hl(0, "SnacksPickerList", { bg = "#161616" })
-- vim.api.nvim_set_hl(0, "SnacksPickerBorder", { fg = "#525252" })
-- End oxocarbon
vim.opt.relativenumber = true
vim.opt.writebackup = false
vim.opt.colorcolumn = "80"
vim.g.virtcolumn_char = "┊"
vim.api.nvim_set_hl(0, "CopilotChatSeparator", { fg = "#3c3c3c" })
-- vim.api.nvim_set_hl(0, "SnacksPickerInputTitle", { bg = "#1d2021" })
-- vim.api.nvim_set_hl(0, "BufferLineFill", { bg = "#1d2021" })

-- Always show bufferline
vim.opt.showtabline = 2

-- Disable snacks animation due to nvim luxmotion conflict
vim.g.snacks_animate = false
