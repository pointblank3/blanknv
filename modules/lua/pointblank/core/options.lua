local g = vim.g
local o = vim.o

-- Disable unused providers
g.loaded_python3_provider = 0
g.loaded_ruby_provider = 0
g.loaded_perl_provider = 0
g.loaded_node_provider = 0

-- Disable netrw (in favour of oil.nvim)
g.loaded_netrw = 1
g.loaded_netrwPlugin = 1

-- Set leader keys
g.mapleader = " "
g.maplocalleader = " "

local indent = 2;

o.guicursor =
"n-v-c:block,i-ci-ve:ver25,r-cr:hor20,o:hor50,a:blinkwait700-blinkoff400-blinkon250-Cursor/lCursor,sm:block-blinkwait175-blinkoff150-blinkon175"
o.scrolloff = 4

o.laststatus = 3
o.showmode = false
o.splitkeep = "screen"

o.cursorline = true
o.cursorlineopt = "number"

o.expandtab = true
o.autoindent = true
o.smartindent = true
o.breakindent = true

o.shiftwidth = indent
o.tabstop = indent
o.softtabstop = indent

o.ignorecase = true
o.smartcase = true
o.mouse = "n"

o.number = true
o.relativenumber = true
o.numberwidth = 2
o.ruler = false

o.signcolumn = "yes"
o.splitbelow = true
o.splitright = true
o.timeoutlen = 400
o.undofile = true

o.updatetime = 2000

