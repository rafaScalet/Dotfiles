add({
  source = "https://github.com/neovim/nvim-lspconfig",
  checkout = "8a9378a822719346a0288fa004dab302ca3c0a8f",
})

add({
  source = "https://github.com/folke/lazydev.nvim",
  checkout = "ff2cbcba459b637ec3fd165a2be59b7bbaeedf0d",
})

add({
  source = "https://github.com/mfussenegger/nvim-jdtls",
  checkout = "77ccaeb422f8c81b647605da5ddb4a7f725cda90",
})

add({
  source = "https://github.com/mrcjkb/rustaceanvim",
  checkout = "f52d71ee7f01f04a820d83530388de8fab1bda05",
})

add({
  source = "https://github.com/b0o/schemastore.nvim",
  checkout = "250aed7415ddd6cb3ea321490c7b35094ed9148d",
})

local mason = require("utils.mason")
local keymap = require("utils.keymap")
local picker = require("utils.snacks").picker

local lazydev = require("lazydev")
local schemastore = require("schemastore")

mason.add({
  "bash-language-server",
  "biome",
  "cspell-lsp",
  "css-lsp",
  "css-variables-language-server",
  "dockerfile-language-server",
  "emmet-language-server",
  "fish-lsp",
  "html-lsp",
  "jdtls",
  "json-lsp",
  "lemminx",
  "lua-language-server",
  "markdown-oxide",
  "nxls",
  "prisma-language-server",
  "pyright",
  "tailwindcss-language-server",
  "taplo",
  "ts_query_ls",
  "typescript-language-server",
  "yaml-language-server",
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

vim.lsp.config("jsonls", {
  settings = {
    json = {
      schemas = schemastore.json.schemas(),
      format = { enable = true },
      validate = { enable = true },
    },
  },
})

vim.lsp.config("denols", {
  root_dir = function(bufnr, on_dir)
    local root = vim.fs.root(bufnr, { "deno.json", "deno.jsonc" })
    if root then
      on_dir(root)
    end
  end,
})

vim.lsp.config("nixd", {
  settings = {
    nixd = {
      nixpkgs = {
        expr = "import <nixpkgs> { }",
      },
      options = {
        nixos = {
          expr = '(builtins.getFlake (builtins.getEnv "NH_FLAKE")).nixosConfigurations.'
            .. vim.uv.os_gethostname()
            .. ".options",
        },
      },
    },
  },
})

local js_inlay_hint = {
  includeInlayParameterNameHints = "all",
  includeInlayFunctionParameterTypeHints = true,
  includeInlayVariableTypeHints = true,
  includeInlayPropertyDeclarationTypeHints = true,
  includeInlayFunctionLikeReturnTypeHints = true,
  includeInlayEnumMemberValueHints = true,
}

vim.lsp.config("ts_ls", {
  settings = {
    typescript = { inlayHints = js_inlay_hint },
    javascript = { inlayHints = js_inlay_hint },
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

vim.lsp.enable({
  "bashls",
  "biome",
  "cspell_ls",
  "css_variables",
  "cssls",
  "dockerls",
  "emmet_language_server",
  "fish_lsp",
  "html",
  "jdtls",
  "jsonls",
  "lemminx",
  "lua_ls",
  "markdown_oxide",
  "nixd",
  "nxls",
  "prismals",
  "pyright",
  "tailwindcss",
  "taplo",
  "ts_ls",
  "ts_query_ls",
  "yamlls",
})

keymap.add({
  { "s", picker.lsp_symbols, "Symbols" },
  { "d", picker.lsp_definitions, "Definitions" },
  { "D", picker.lsp_declarations, "Declarations" },
  { "i", picker.lsp_implementations, "Implementations" },
  { "t", picker.lsp_type_definitions, "Types" },
  { "w", picker.lsp_workspace_symbols, "Workspace Symbols" },
}, { prefix = "<leader>lf", group = "Find" })

keymap.add({
  { "i", "<cmd>checkhealth vim.lsp<cr>", "Show info about active LSPs" },
  { "R", "<cmd>lsp restart<cr>", "Restart all LSPs" },
  { "s", "<cmd>lsp stop<cr>", "Stop all LSPs" },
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
