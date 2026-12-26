return {
  "nvim-surround-wk",
  event = { "BufRead", "BufNewFile" },

  after = function()
    require("lz.n").trigger_load({ "nvim-surround", "which-key.nvim" })
    require("nvim-surround-wk").setup()
  end
}
