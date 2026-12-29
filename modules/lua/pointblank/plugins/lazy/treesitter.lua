return {
  "nvim-treesitter",
  event = "DeferredUIEnter",

  after = function()
    vim.api.nvim_create_autocmd("FileType", {
      callback = function()
        -- highlighting, injections, and more.
        pcall(vim.treesitter.start)

        -- indentation
        vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
      end
    })
  end
}
