return {
  "neogit",
  keys = {
    {
      "<leader>gg",
      function()
        require("neogit").open({ kind = "replace" })
      end,
      desc = "Open Neogit",
    }
  },

  after = function()
    require("neogit").setup({
      disable_hint = true,
      graph_style = "kitty",
      ---@diagnostic disable-next-line:missing-fields
      signs = {
        item = { "", "" }
      },
      commit_popup = {
        kind = "floating"
      },
      ---@diagnostic disable-next-line:missing-fields
      commit_view = {
        verify_commit = true,
      },
      integrations = {
        snacks = true,
      }
    })
  end
}
