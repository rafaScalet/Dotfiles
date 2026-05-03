add({
  source = "https://github.com/nvim-treesitter/nvim-treesitter",
  checkout = "4916d6592ede8c07973490d9322f187e07dfefac",
})

add({
  source = "https://github.com/nvim-treesitter/nvim-treesitter-textobjects",
  checkout = "851e865342e5a4cb1ae23d31caf6e991e1c99f1e",
})

add({
  source = "https://github.com/Wansmer/treesj",
  checkout = "26bc2a8432ba3ea79ed6aa346fba780a3d372570",
})

local keymap = require("utils.keymap")

local treesitter = require("nvim-treesitter")
local parsers = require("nvim-treesitter.parsers")

local textobject = require("nvim-treesitter-textobjects")
local treesj = require("treesj")

textobject.select = require("nvim-treesitter-textobjects.select")
textobject.swap = require("nvim-treesitter-textobjects.swap")

treesitter.install({
  "awk",
  "bash",
  "comment",
  "css",
  "diff",
  "git_rebase",
  "gitcommit",
  "html",
  "markdown",
  "markdown_inline",
  "query",
  "regex",
  "sql",
  "vim",
  "vimdoc",
})

vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("TreesitterAutoInstall", { clear = true }),
  callback = function(args)
    local function start(bufnr, lang)
      vim.treesitter.start(bufnr, lang)
      vim.bo[bufnr].syntax = "on"
    end

    local ft = vim.bo[args.buf].filetype
    if not ft or ft == "" then
      return
    end

    local lang = vim.treesitter.language.get_lang(ft)
    if not lang or not parsers[lang] then
      return
    end

    if vim.treesitter.language.add(lang) then
      start(args.buf, lang)
      return
    end

    treesitter.install(lang):await(function()
      start(args.buf, lang)
    end)
  end,
})

treesj.setup({ use_default_keymaps = false })

textobject.setup({
  select = { lookahead = true },
  move = { set_jumps = true },
})

keymap.add({
  { "<BS>", "<cmd>normal van<cr>", "Incremental Selection" },
  { "<Tab>", "<cmd>normal vin<cr>", "Decremental Selection" },
})

keymap.add({
  {
    "<BS>",
    function()
      vim.api.nvim_feedkeys("an", "v", false)
    end,
    "Incremental Selection",
  },
  {
    "<Tab>",
    function()
      vim.api.nvim_feedkeys("in", "v", false)
    end,
    "Decremental Selection",
  },
}, { mode = { "v" } })

keymap.add({
  { "af", { "@function.outer", "textobjects" }, "Around Function" },
  { "if", { "@function.inner", "textobjects" }, "Inner Function" },
  { "aC", { "@class.outer", "textobjects" }, "Around Class" },
  { "iC", { "@class.inner", "textobjects" }, "Inner Class" },
  { "ac", { "@comment.outer", "textobjects" }, "Around Comment" },
  { "ic", { "@comment.inner", "textobjects" }, "Inner Comment" },
}, {
  mode = { "x", "o" },
  cmd_wrapper = function(value)
    return function()
      textobject.select.select_textobject(value[1], value[2])
    end
  end,
})

keymap.add({
  { "n", "swap_next", "Next Parameter" },
  { "p", "swap_previous", "Previous Parameter" },
}, {
  prefix = "<leader>cs",
  group = "Swap",
  cmd_wrapper = function(value)
    return function()
      textobject.swap[value]("@parameter.inner")
    end
  end,
})

vim.api.nvim_create_user_command("TSActiveParser", function()
  local title = "TreeSitter Active Parsers"
  local ok, parser = pcall(vim.treesitter.get_parser)
  if not ok or not parser then
    vim.notify("TreeSitter isn't activated in this buffer", "warn", { title = title })
    return
  end

  local parser_list = {}

  local function collect(p)
    table.insert(parser_list, "- " .. p:lang())
    for _, child in pairs(p:children()) do
      collect(child)
    end
  end

  collect(parser)

  local uniq = {}
  for _, p in ipairs(parser_list) do
    uniq[p] = true
  end

  local result = vim.tbl_keys(uniq)
  table.sort(result)

  vim.notify(table.concat(result, "\n"), "info", { title = title })
end, {})

vim.api.nvim_create_user_command("TSListInstalled", function()
  local installed = treesitter.get_installed()

  table.sort(installed)

  vim.notify("- " .. table.concat(installed, "\n- "))
end, {})

keymap.add({
  { "p", "<cmd>TSJToggle<cr>", "Collapse Tree" },
  { "k", "<cmd>TSActiveParser<cr>", "Active Parsers" },
  { "i", "<cmd>InspectTree<cr>", "Inspect Tree" },
  { "e", "<cmd>EditQuery<cr>", "Edit Query" },
}, { prefix = "<leader>ck", group = "Treesitter" })
