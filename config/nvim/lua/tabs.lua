local keymap = require("utils.keymap")

keymap.add({
  { "n", "<cmd>tabnew<cr>", "New" },
  { "r", "g<Tab>", "Recent" },
  { "l", "<cmd>tabnext<cr>", "Next" },
  { "h", "<cmd>tabprevious<cr>", "Previous" },
  { "t", "<cmd>wincmd T<cr>", "Move window to new Tab" },
}, { prefix = "<leader>t", group = "Tabs" })
