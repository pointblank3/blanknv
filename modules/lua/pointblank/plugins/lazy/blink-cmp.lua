return {
  "blink.cmp",
  event = { "BufRead", "BufNewFile" },

  after = function()
    require("blink.cmp").setup({
      keymap = {
        preset = "default",
        ["<Tab>"] = {
          "select_and_accept",
          "fallback",
        },

        ["<C-n>"] = { "snippet_forward" },
        ["<C-p>"] = { "snippet_backward" },
        ["<C-j>"] = { "select_next" },
        ["<C-k>"] = { "select_prev" },
      },
      appearance = {
        nerd_font_variant = "normal"
      },
      signature = {
        enabled = true,
        window = {
          border = "rounded",
          winhighlight = "Normal:Normal,FloatBorder:FloatBorder,CursorLine:BlinkCmpDocCursorLine,Search:None",
        }
      },
      completion = {
        menu = {
          border = "rounded",
          scrollbar = false,
        },
        ghost_text = { enabled = true },
        documentation = {
          window = {
            border = "rounded",
            scrollbar = false,
            winhighlight = "Pmenu:Pmenu,FloatBorder:FloatBorder,CursorLine:Visual,Search:None",
          },
          auto_show = true,
          auto_show_delay_ms = 200,
        }
      },

      cmdline = {
        completion = {
          menu = { auto_show = true }
        }
      },
    })
  end
}
