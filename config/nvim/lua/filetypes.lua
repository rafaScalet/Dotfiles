vim.filetype.add({
  filename = {
    ["swag.conf"] = "nginx",
    ["Caddyfile"] = "caddy",
  },
  pattern = {
    ["%.env%..*"] = "sh",
    ["Dockerfile.*"] = "dockerfile",
    ["caddy"] = "caddy",
  },
})
