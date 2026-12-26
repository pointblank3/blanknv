return {
  "gitsigns.nvim",
  event = { "BufRead", "BufNewFile" },

  after = function()
    require("gitsigns").setup()
  end
}
