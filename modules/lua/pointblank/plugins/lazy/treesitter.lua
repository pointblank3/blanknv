return {
  "nvim-treesitter",
  event = "DeferredUIEnter",

  after = function()
    vim.api.nvim_create_autocmd("FileType", {
      callback = function()
        pcall(vim.treesitter.start)
      end
    })
  end
}
