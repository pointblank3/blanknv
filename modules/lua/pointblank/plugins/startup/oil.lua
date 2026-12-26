return {
  "oil.nvim",
  lazy = false,
  keys = {
    {
      "-",
      function()
        require("oil").open()
      end,
      desc = "Open Oil",
    },
    {
      "<leader>-",
      function()
        require("oil").open_float()
      end,
      desc = "Open Oil (float)",
    }
  },

  after = function()
    require("oil").setup({
      default_file_explorer = true,
      keymaps = {
        ["<C-h>"] = false,
        ["<C-l>"] = false,
      },
      columns = {
        "permissions",
        "mtime",
        "size",
        "icon",
      },
      skip_confirm_for_simple_edits = true,
    })
  end
}
