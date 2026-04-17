add({
  source = "https://github.com/christoomey/vim-tmux-navigator",
  checkout = "e41c431a0c7b7388ae7ba341f01a0d217eb3a432",
})

local keymap = require("utils.keymap")

keymap.add({
  { "<c-h>", "<cmd>TmuxNavigateLeft<cr>", "Navigate to Left" },
  { "<c-j>", "<cmd>TmuxNavigateDown<cr>", "Navigate ro Down" },
  { "<c-k>", "<cmd>TmuxNavigateUp<cr>", "Navigate to Up" },
  { "<c-l>", "<cmd>TmuxNavigateRight<cr>", "Navigate to Right" },
  { "<c-\\>", "<cmd>TmuxNavigatePrevious<cr>", "Navigate to Previous Window" },
})

vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
  pattern = { "**/*.tmux" },
  callback = function()
    vim.bo.filetype = "tmux"
  end,
})

keymap.add({
  { "<C-up>", "<c-w>+", "Resize Split Up" },
  { "<C-down>", "<c-w>-", "Resize Split Down" },
  { "<C-left>", "<c-w>5>", "Resize Split to Left" },
  { "<C-right>", "<c-w>5<", "Resize Split to Right" },
}, { mode = { "n", "x", "i" } })
