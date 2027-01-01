return {
  "lazydev.nvim",
  ft = "lua",

  after = function()
    require("lazydev").setup({
      library = {
        -- See the configuration section for more details
        -- Load LuaLS's bundled luv types when `vim.uv` is found (Neovim < 0.12).
        { path = "${lua_ls}/luv/library",                  words = { "vim%.uv" } },
        -- Load nvim-lspconfig's generated types for `lspconfig.settings.*` annotations.
        { path = "nvim-lspconfig/lua/lspconfig/types/lsp", words = { "lspconfig%.settings%." } }
      },
    })

    require("blink.cmp").setup({
      sources = {
        default = { "lazydev", "lsp", "path", "snippets", "buffer" },
        providers = {
          lazydev = {
            name = "LazyDev",
            module = "lazydev.integrations.blink",
            score_offset = 100,
          }
        }
      },
    })
  end
}
