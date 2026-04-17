local M = {}

local snacks_initialized = false

add({
  source = "https://github.com/folke/snacks.nvim",
  checkout = "ad9ede6a9cddf16cedbd31b8932d6dcdee9b716e",
})

local snacks = require("snacks")

if not snacks_initialized then
  snacks_initialized = true

  snacks.setup({
    notifier = { enabled = true },
    statuscolumn = {
      enabled = true,
      folds = { git_hl = true, open = true },
    },
    picker = { enabled = true, icons = { files = { enabled = false } } },
    words = { enabled = true },
    image = { enabled = true },
    explorer = {
      replace_netrw = true,
      trash = true,
    },
  })
end

M.picker = require("snacks.picker")

return M
