add({
  source = "https://github.com/folke/noice.nvim",
  checkout = "7bfd942445fb63089b59f97ca487d605e715f155",
  depends = { "https://github.com/MunifTanjim/nui.nvim" },
})

local noice = require("noice")

noice.setup({
  lsp = {
    override = {
      ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
      ["vim.lsp.util.stylize_markdown"] = true,
      ["cmp.entry.get_documentation"] = true,
    },
  },
  presets = {
    bottom_search = false,
    command_palette = true,
    long_message_to_split = true,
    inc_rename = false,
    lsp_doc_border = false,
  },
})
