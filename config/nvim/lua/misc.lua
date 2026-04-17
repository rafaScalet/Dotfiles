add({
  source = "https://github.com/kawre/neotab.nvim",
  checkout = "e99d3e28c5a2066d2d368dfe4ef3827c8d75d337",
})

add({
  source = "https://github.com/NMAC427/guess-indent.nvim",
  checkout = "84a4987ff36798c2fc1169cbaff67960aed9776f",
})

add({
  source = "https://github.com/brenoprata10/nvim-highlight-colors",
  checkout = "e2cb22089cc2358b2b995c09578224f142de6039",
})

add({
  source = "https://github.com/chaoren/vim-wordmotion",
  checkout = "81d9bd298376ab0dc465c85d55afa4cb8d5f47a1",
})

local neotab = require("neotab")
local guess_indent = require("guess-indent")
local highlight = require("nvim-highlight-colors")

neotab.setup({})

guess_indent.setup({})

highlight.setup({})

vim.api.nvim_create_autocmd("BufWritePre", {
  desc = "Create all subfolders for a file",
  group = vim.api.nvim_create_augroup("CreateSubfolders", { clear = true }),
  callback = function()
    local dir = vim.fn.expand("<afile>:p:h")
    if vim.fn.isdirectory(dir) == 0 then
      vim.fn.mkdir(dir, "p")
    end
  end,
})
