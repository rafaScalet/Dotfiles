add({
  source = "https://github.com/JoosepAlviste/nvim-ts-context-commentstring",
  checkout = "6141a40173c6efa98242dc951ed4b6f892c97027",
})

local comment = require("mini.comment")
local ts_comment = require("ts_context_commentstring")

comment.setup({
  options = {
    custom_commentstring = function()
      return ts_comment.calculate_commentstring() or vim.bo.commentstring
    end,
  },
  mappings = {
    -- stylua: ignore start
    comment        = "<leader>cc",
    comment_line   = "<leader>ccc",
    comment_visual = "<leader>cc",
    textobject     = "<leader>cc",
    -- stylua: ignore end
  },
})
