add({
  source = "https://github.com/kevinhwang91/nvim-ufo",
  checkout = "ab3eb124062422d276fae49e0dd63b3ad1062cfc",
  depends = { "https://github.com/kevinhwang91/promise-async" },
})

local keymap = require("utils.keymap")

local ufo = require("ufo")

ufo.setup({})

vim.opt.foldcolumn = "1"
vim.opt.foldlevel = 99
vim.opt.foldlevelstart = 99
vim.opt.foldenable = true

keymap.add({
  { "R", ufo.openAllFolds, "Open All Folds" },
  { "M", ufo.closeAllFolds, "Close All Folds" },
}, { prefix = "z" })
