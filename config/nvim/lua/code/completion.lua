add({
  source = "https://github.com/saghen/blink.cmp",
  checkout = "78336bc89ee5365633bcf754d93df01678b5c08f",
})

add({
  source = "https://github.com/bydlw98/blink-cmp-env",
  checkout = "99af62c1f9aa46005e8f50ad4ccee581946546ca",
})

local blink = require("blink.cmp")

blink.setup({
  keymap = { preset = "default" },
  appearance = { nerd_font_variant = "mono" },
  cmdline = { enabled = false },
  term = { enabled = true },
  signature = { enabled = true },
  completion = { documentation = { auto_show = true } },
  sources = {
    default = { "buffer", "env", "lsp", "path", "snippets", "omni" },
    per_filetype = {
      lua = { inherit_defaults = true, "lazydev" },
    },
    providers = {
      env = { module = "blink-cmp-env", name = "Environment Variables" },
      lazydev = { module = "lazydev.integrations.blink", score_offset = 100, name = "LazyDev" },
      lsp = { fallbacks = {}, score_offset = 99 },
      buffer = { score_offset = 97 },
      snippets = { score_offset = 98 },
    },
  },
  fuzzy = { implementation = "prefer_rust_with_warning" },
})
