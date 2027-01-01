return {
  "blink.cmp",
  event = { "BufRead", "BufNewFile" },
  before = function()
    require("lz.n").trigger_load("friendly-snippets")
  end,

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

          draw = {
            components = {
              kind_icon = {
                text = function(ctx)
                  local icons = require("pointblank.core.icons")
                  local icon = (icons[ctx.kind] or "󰈚")

                  return icon
                end
              },
            },
          },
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

      sources = {
        providers = {
          snippets = {
            opts = { friendly_snippets = true, }
          },
        },
      },
    })
  end
}
