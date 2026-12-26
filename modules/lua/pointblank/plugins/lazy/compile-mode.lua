return {
  "compile-mode.nvim",
  before = function()
    require("lz.n").trigger_load("plenary.nvim")
  end,
  keys = {
    {
      "<C-c><C-o>",
      function()
        require("compile-mode").compile()
      end,
      desc = "Compile",
    },
    {
      "<C-c><C-c>",
      function()
        require("compile-mode").recompile()
      end,
      desc = "Recompile",
    }
  },

  after = function()
    vim.g.compile_mode = {
      default_command = "",
      buffer_name = "[compilation]",
    }
  end
}
