add({
  source = "https://github.com/nvim-lualine/lualine.nvim",
  checkout = "a905eeebc4e63fdc48b5135d3bf8aea5618fb21c",
})

local lualine = require("lualine")

local custom_theme = require("lualine.themes.catppuccin-mocha")

custom_theme.normal.b.bg = ""
custom_theme.normal.c.bg = ""
custom_theme.inactive.b.bg = ""
custom_theme.inactive.c.bg = ""
custom_theme.insert.b.bg = ""
custom_theme.visual.b.bg = ""
custom_theme.command.b.bg = ""
custom_theme.terminal.b.bg = ""
custom_theme.replace.b.bg = ""

local function recording()
  local reg = vim.fn.reg_recording()

  if reg ~= "" then
    return "@" .. reg
  else
    return ""
  end
end

lualine.setup({
  options = {
    theme = custom_theme,
    component_separators = "",
    section_separators = "",
    always_divide_middle = false,
    always_show_tabline = false,
  },
  tabline = {
    lualine_a = {},
    lualine_b = {
      { "tabs", mode = 2, use_mode_colors = true },
    },
    lualine_c = {},
    lualine_x = {},
    lualine_y = {},
    lualine_z = {},
  },
  sections = {
    lualine_a = {},
    lualine_b = {
      { "mode" },
      { recording },
    },
    lualine_c = {
      "%=",
      { "diff" },
      { "diagnostics" },
    },
    lualine_x = {},
    lualine_y = {
      { "branch" },
      { "filename" },
    },
    lualine_z = {},
  },
})
