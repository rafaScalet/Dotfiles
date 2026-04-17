add({
  source = "https://github.com/neovim/nvim-lspconfig",
  checkout = "8a9378a822719346a0288fa004dab302ca3c0a8f",
})

add({
  source = "https://github.com/folke/lazydev.nvim",
  checkout = "ff2cbcba459b637ec3fd165a2be59b7bbaeedf0d",
})

local mason = require("utils.mason")
local keymap = require("utils.keymap")
local picker = require("utils.snacks").picker

local lazydev = require("lazydev")

mason.add({
  "lua-language-server",
})

lazydev.setup({
  library = {
    { path = "${3rd}/luv/library", words = { "vim%.uv" } },
    "~/.config/yazi/plugins/types.yazi/",
  },
})

vim.lsp.config("lua_ls", {
  settings = {
    Lua = {
      workspace = {
        library = { vim.env.VIMRUNTIME },
      },
    },
  },
})

vim.lsp.config("*", {
  capabilities = {
    textDocument = {
      completion = {
        completionItem = {
          documentationFormat = { "markdown", "plaintext" },
        },
      },
    },
  },
})

vim.lsp.enable({ "lua_ls" })

keymap.add({
  { "s", picker.lsp_symbols, "Symbols" },
  { "d", picker.lsp_definitions, "Definitions" },
  { "D", picker.lsp_declarations, "Declarations" },
  { "i", picker.lsp_implementations, "Implementations" },
  { "t", picker.lsp_type_definitions, "Types" },
  { "w", picker.lsp_workspace_symbols, "Workspace Symbols" },
}, { prefix = "<leader>lf", group = "Find" })

keymap.add({
  { "i", "<cmd>LspInfo<cr>", "Show info about active LSPs" },
  { "R", "<cmd>LspRestart<cr>", "Restart all LSPs" },
  { "s", "<cmd>LspStop<cr>", "Stop all LSPs" },
  { "h", vim.lsp.buf.hover, "Show Info Hover" },
  { "r", picker.lsp_references, "References" },
  { "c", picker.lsp_config, "Config" },
}, { prefix = "<leader>l", group = "LSP" })

keymap.add({
  { "a", vim.lsp.buf.code_action, "Code Actions" },
  { "r", vim.lsp.buf.rename, "Rename Symbol" },
  { "f", vim.lsp.buf.format, "LSP Format" },
}, { prefix = "<leader>lc", group = "Code" })

keymap.add({
  { "d", vim.lsp.buf.definition, "Go To Definition" },
  { "i", vim.lsp.buf.implementation, "Go To Implementation" },
  { "t", vim.lsp.buf.type_definition, "Go To Type Definition" },
}, { prefix = "<leader>lg", group = "Go To" })

keymap.add({
  { "a", "<cmd>LspActive all<cr>", "all" },
  { "b", "<cmd>LspActive buffer<cr>", "active buffer" },
}, { prefix = "<leader>la", group = "Active" })

keymap.add({
  {
    "p",
    function()
      local enabled = vim.lsp.inlay_hint.is_enabled()
      vim.lsp.inlay_hint.enable(not enabled)
      vim.notify((enabled and "no%s" or "  %s"):format("inlay_hint (LSP)"))
    end,
    "Toggle Inlay Hints",
  },
}, { prefix = "<localLeader>" })
