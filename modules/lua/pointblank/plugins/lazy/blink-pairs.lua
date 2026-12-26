return {
  "blink.pairs",
  event = { "BufRead", "BufNewFile" },

  after = function()
    require("lz.n").trigger_load("blink.lib")
    require('blink.pairs').setup({
      highlights = {
        groups = { "BlinkPairs" },
      },
    })
  end
}
