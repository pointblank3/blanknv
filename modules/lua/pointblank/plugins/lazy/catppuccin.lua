return {
  "catppuccin",
  auto_enable = true,
  colorscheme = {
    "catppuccin",
    "catppuccin-mocha",
    "catppuccin-macchiato",
    "catppuccin-frappe",
    "catppuccin-latte",
  },

  after = function()
    require("catppuccin").setup({
      flavour = "mocha",
      transparent_background = false,
      float = {
        transparent = true,
        solid = true,
      },
      term_colors = false,
      auto_integrations = true,
      color_overrides = {
        mocha = {
          base = "#11111b",
          crust = "#45475a",
        },
      },
      integrations = {
        snacks = {
          enabled = true,
          indent_scope_color = "blue",
        },
      },
      custom_highlights = function(colors)
        return {
          CompileModeError = { fg = colors.red },
          CompileModeInfo = { fg = colors.green },
          CompileModeWarning = { fg = colors.peach },    -- "Dark Yellow"

          CompileModeMessageRow = { fg = colors.mauve }, -- "Magenta"
          CompileModeMessageCol = { fg = colors.teal },  -- "Cyan"

          EndOfBuffer = { fg = colors.base, },

          BlinkCmpMenu = { fg = colors.base },
          BlinkCmpMenuBorder = { bg = colors.base },
        }
      end
    })
  end,
}
