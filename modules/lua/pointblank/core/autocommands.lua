local aug = vim.api.nvim_create_augroup("PointBlank", { clear = true })

vim.api.nvim_create_autocmd("TextYankPost", {
  group = aug,
  pattern = "*",
  desc = "Highlight selection on yank",
  callback = function()
    vim.hl.hl_op({ timeout = 150, visual = true })
  end
})

vim.api.nvim_create_autocmd("FileType", {
  group = aug,
  desc = "Set indents to proper levels",
  pattern = {
    "rust",
    "c",
    "cpp",
    "python",
    "qml",
    "odin",
  },
  callback = function()
    vim.bo.shiftwidth = 4
    vim.bo.tabstop = 4
    vim.bo.softtabstop = 4
  end
})

vim.api.nvim_create_autocmd("FileType", {
  group = aug,
  desc = "Set indents to proper levels",
  pattern = {
    "go"
  },
  callback = function()
    vim.bo.shiftwidth = 4
    vim.bo.tabstop = 4
    vim.bo.softtabstop = 4
    vim.bo.expandtab = false
  end
})
