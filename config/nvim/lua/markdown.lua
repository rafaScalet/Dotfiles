local render = require("render-markdown")

render.setup({
  -- render_modes = { "n", "i", "c", "t" },
  sign = {
    enabled = false,
  },
  completions = {
    blink = { enabled = true },
    lsp = { enabled = true },
  },
  heading = {
    position = "inline",
    -- backgrounds = {}
  },
  code = {
    border = "thin",
  },
})
