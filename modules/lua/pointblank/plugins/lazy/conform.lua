return {
  "conform.nvim",
  event = "BufWritePre",

  after = function()
    require("conform").setup({
      default_format_opts = {
        lsp_format = "fallback",
      },
      format_on_save = {
        timeout_ms = 500,
        lsp_format = "fallback",
      },
      formatters_by_ft = {
        lua = { "stylua" },
        python = { "ruff" },
        rust = { "rustfmt" },
        nix = { "nixfmt" },
      },
    })
  end
}
