# BlankNv

A small Neovim configuration packaged as a Nix flake. `nix-wrapper-modules` wraps Neovim nightly with its Lua config, plugins, and language servers in the store, so running it needs no dotfiles in `~/.config/nvim`.

## Run it

```sh
nix run github:pointblank3/blanknv
```

Language servers enabled by default are rust-analyzer, gopls, zls, basedpyright, lua-language-server, and nil. Typst, Svelte, Arduino, clangd, and haskell-language-server are defined but off.

Plugins and LSP options live in `modules/module.nix` and `modules/lspServers.nix`. The flake exports `modules.neovim.main` for use with `nix-wrapper-modules`.

Supports `x86_64-linux`, `aarch64-linux`, `riscv64-linux`, and `aarch64-darwin`. MIT licensed.
