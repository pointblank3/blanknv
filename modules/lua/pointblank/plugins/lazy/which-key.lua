return {
  "which-key.nvim",
  event = "DeferredUIEnter",
  keys = {
    {
      "<leader>?",
      function()
        require("which-key").show({ global = false })
      end,
      desc = "Buffer Local Keymaps (which-key)",
    }
  },

  after = function()
    require("which-key").setup({
      preset = "helix",
      win = {
        border = "single",
      },

      spec = {
        {
          "<leader>s",
          group = "search",
        },
        {
          "<leader>g",
          group = "git",
          icon = " ",
        },
        {
          "<leader>l",
          group = "lsp",
          icon = " ",
        },
      }
    })
  end
}
