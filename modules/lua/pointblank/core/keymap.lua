local map = function(mode, key, action, desc, opts)
  opts = opts or {}
  vim.keymap.set(mode, key, action, { desc = desc })
end

local closing_chars = {
  ["{"] = "}",
  ["["] = "]",
  ["<"] = ">",
}
vim.keymap.set("i", "<C-a>", function()
  local opening = vim.fn.getcharstr()
  local closing = closing_chars[opening] or opening

  local keys = vim.api.nvim_replace_termcodes(
    "<C-o>x<C-o>e<C-o>a",
    true,
    false,
    true
  )

  vim.api.nvim_feedkeys(keys, "m", false)

  vim.schedule(function()
    vim.api.nvim_paste(closing, false, -1)
  end)
end, { desc = "Put in surround" })

map("n", "<leader>w", "<cmd>w<cr>", "Save")

map("n", "<C-d>", "<C-d>zz", "Centered <C-d>")
map("n", "<C-u>", "<C-u>zz", "Centered <C-u>")

map("n", "n", "nzzzv", "Centered next in search")
map("n", "N", "Nzzzv", "Centered prev in search")

map("n", "<C-q>", "<cmd>e#<cr>", "Most recent buffer")

map("v", "J", ":m, '>+1<CR>gv=gv", "Move line down")
map("v", "K", ":m, '<-2<CR>gv=gv", "Move line up")

map({ "v", "n" }, "y", "\"+y", "Yank to clipboard")
map({ "n", "v" }, "D", "\"_d", "Delete w/o yank")

map("n", "<leader><esc>", "<cmd>nohlsearch<cr>", "No highlight search")
map("n", "<C-x><C-l>", function()
  local ns = vim.api.nvim_create_namespace("nvim.multicursor")
  vim.api.nvim_buf_clear_namespace(0, ns, 0, -1)
end, "Clear all multicursors")

-- LSP:
map("n", "<leader>la", function() vim.lsp.buf.code_action() end, "Code actions")
map("n", "<leader>lc", function() vim.lsp.codelens.run() end, "Run codelens")
map("n", "<leader>ld", function() vim.diagnostic.open_float() end, "Diagnostic popup")
map("n", "<leader>lf", function() require('conform').format() end, "Format")
map("n", "<leader>li", function() vim.lsp.buf.implementation() end, "Implementation")
map("n", "<leader>lh", function() vim.lsp.buf.hover() end, "Hover")
map("n", "<leader>ll", function() vim.lsp.codelens.run() end, "Codelens run")
map("n", "<leader>lr", function() vim.lsp.buf.rename() end, "Rename")
map("n", "<leader>lR", function() vim.lsp.buf.references() end, "References")
map("n", "<leader>ls", function() vim.lsp.buf.definition() end, "Source definition")
map("n", "<leader>lt", function() vim.lsp.buf.type_definition() end, "Type definition")
map("n", "<leader>lt", function() vim.lsp.buf.type_definition() end, "Type definition")

map("n", "K", function() vim.lsp.buf.hover({ border = "rounded" }) end, "Hover")
map("i", "<C-u>", function() vim.lsp.buf.hover({ border = "rounded" }) end, "Hover")
