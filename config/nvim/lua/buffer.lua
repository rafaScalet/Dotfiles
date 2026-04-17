local keymap = require("utils.keymap")

keymap.add({
  { "d", "<cmd>bdelete<cr>", "Delete" },
  { "D", "<cmd>bdelete!<cr>", "Force Delete" },
  { "N", "<cmd>bnext<cr>", "Next" },
  { "P", "<cmd>bprev<cr>", "Previous" },
  { "f", "<cmd>bfirst<cr>", "First" },
  { "l", "<cmd>blast<cr>", "Last" },
  { "m", "<cmd>bmodified<cr>", "Modified" },
  { "r", "<cmd>e#<cr>", "Recent" },
  { "n", "<cmd>enew<cr>", "New" },
  { "i", "<cmd>BufferInfo filetype<cr>", "Type" },
  { "o", "<cmd>BufferInfo fileformat<cr>", "Format" },
  { "e", "<cmd>BufferInfo fileencoding<cr>", "Encoding" },
}, { prefix = "<leader>b", group = "Buffer" })
