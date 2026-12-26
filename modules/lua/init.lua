-- Makes sure that this runs before any Lua modules are loaded
vim.loader.enable()

require("pointblank.core.options")
require("pointblank.core.keymap")
require("pointblank.core.commands")
require("pointblank.core.autocommands")
require("pointblank.core.lsp")

require("lz.n").load("pointblank.plugins.lazy")
require("lz.n").load("pointblank.plugins.startup")

vim.cmd.colorscheme("catppuccin-mocha")
