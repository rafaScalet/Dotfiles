add({
  source = "https://github.com/catppuccin/nvim",
  name = "catppuccin",
  checkout = "426dbebe06b5c69fd846ceb17b42e12f890aedf1",
})

local catppuccin = require("catppuccin")

catppuccin.setup({
  transparent_background = true,
  show_end_of_buffer = true,
})

vim.cmd.colorscheme("catppuccin")
