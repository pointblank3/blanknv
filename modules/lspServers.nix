{ moduleWithSystem, ... }:
{
  flake.modules.neovim.lspServers = moduleWithSystem (
    {
      self',
      pkgs,
      inputs',
      ...
    }:
    {
      config,
      wlib,
      lib,
      ...
    }:
    let
      mkLanguageServerOpts = { name, pkg }: {
        enable = lib.mkEnableOption "Whether to enable the language server for ${name}";
        package = lib.mkPackageOption pkgs pkg { };
      };

      cfg = config.lsp;
    in
    {
      options.lsp = {
        rust = mkLanguageServerOpts {
          name = "rust (rust-analyzer)";
          pkg = "rust-analyzer";
        };
        go = mkLanguageServerOpts {
          name = "go (gopls)";
          pkg = "gopls";
        };
        typst = mkLanguageServerOpts {
          name = "typst (tinymist)";
          pkg = "tinymist";
        };
        zig = mkLanguageServerOpts {
          name = "zig (zls)";
          pkg = "zls";
        };
        python = mkLanguageServerOpts {
          name = "python (basedpyright)";
          pkg = "basedpyright";
        };
        svelte = mkLanguageServerOpts {
          name = "svelte (svelte-language-server)";
          pkg = "svelte-language-server";
        };
        lua = mkLanguageServerOpts {
          name = "lua (lua-language-server)";
          pkg = "lua-language-server";
        };
        arduino = mkLanguageServerOpts {
          name = "arduino (arduino-language-server)";
          pkg = "arduino-language-server";
        };
        c-cpp = mkLanguageServerOpts {
          name = "c/c++ (clangd)";
          pkg = "clang-tools";
        };
        haskell = mkLanguageServerOpts {
          name = "haskell (haskell-language-server)";
          pkg = "haskell-language-server";
        };
        nix = mkLanguageServerOpts {
          name = "nix (nil_ls)";
          pkg = "nil";
        };
      };

      config = lib.mkMerge [
        (lib.mkIf cfg.rust.enable {
          runtimePkgs = [
            cfg.rust.package
          ];
          specs.rust = {
            data = null;
            config =
              # lua
              ''
                vim.lsp.config("rust_analyzer", {
                  settings = {
                    ['rust-analyzer'] = {
                        procMacro = {
                          enable = false,
                        },
                        rustc = {
                          source = "discover",
                        },

                        cargo = {
                          buildScripts = {
                            enable = true,
                          },
                          autoreload = true,
                          features = "all",
                        },
                        check = {
                          command = "clippy",
                          features = "all",
                        },
                        files = {
                          exclude = {
                            ".direnv",
                            ".git",
                            "node_modules",
                            "target",
                          },
                          watcher = "server",
                        },

                        diagnostics = {
                          enable = true,
                          styleLints = {
                            enable = true,
                          },
                        },
                        inlayHints = {
                          expressionAdjustmentHints = {
                            enable = false,
                          },
                          implicitDrops = {
                            enable = false,
                          },

                          bindingModeHints = {
                            enable = true,
                          },
                          closureStyle = "rust_analyzer",
                          closeReturnTypeHints = {
                            enable = "always",
                          },
                          discriminantHints = {
                            enable = true,
                          },
                          rangeExclusiveHints = {
                            enable = true,
                          },
                          closingBraceHints = {
                            enable = true,
                            minLines = 50,
                          },
                          lifetimeElisionHints = {
                            enable = "skip_trivial",
                            useParameterNames = true,
                          },
                        },
                      }
                  },
                })

                vim.lsp.enable("rust_analyzer")
              '';
          };
        })
        (lib.mkIf cfg.lua.enable {
          runtimePkgs = [
            cfg.lua.package
          ];
          specs.lua = {
            data = null;
            config =
              # lua
              ''
                vim.lsp.enable("lua_ls")
              '';
          };
        })

        (lib.mkIf cfg.go.enable {
          runtimePkgs = [
            cfg.go.package
          ];
          specs.go = {
            data = null;
            config =
              # lua
              ''
                vim.lsp.enable("gopls")
              '';
          };
        })

        (lib.mkIf cfg.typst.enable {
          runtimePkgs = [
            cfg.typst.package
          ];
          specs.typst = {
            data = null;
            config =
              # lua
              ''
                vim.lsp.enable("tinymist")
              '';
          };
        })

        (lib.mkIf cfg.zig.enable {
          runtimePkgs = [
            cfg.zig.package
          ];
          specs.zig = {
            data = null;
            config =
              # lua
              ''
                vim.lsp.enable("zls")
              '';
          };
        })

        (lib.mkIf cfg.python.enable {
          runtimePkgs = [
            cfg.python.package
          ];
          specs.python = {
            data = null;
            config =
              # lua
              ''
                vim.lsp.enable("basedpyright")
              '';
          };
        })

        (lib.mkIf cfg.svelte.enable {
          runtimePkgs = [
            cfg.svelte.package
          ];
          specs.svelte = {
            data = null;
            config =
              # lua
              ''
                vim.lsp.enable("svelte")
              '';
          };
        })

        (lib.mkIf cfg.arduino.enable {
          runtimePkgs = [
            cfg.arduino.package
          ];
          specs.arduino = {
            data = null;
            config =
              # lua
              ''
                vim.lsp.enable("arduino_language_server")
              '';
          };
        })

        (lib.mkIf cfg.c-cpp.enable {
          runtimePkgs = [
            cfg.c-cpp.package
          ];
          specs.c-cpp = {
            data = null;
            config =
              # lua
              ''
                vim.lsp.enable("clangd")
              '';
          };
        })

        (lib.mkIf cfg.haskell.enable {
          runtimePkgs = [
            cfg.haskell.package
          ];
          specs.haskell = {
            data = null;
            config =
              # lua
              ''
                vim.lsp.enable("hls")
              '';
          };
        })

        (lib.mkIf cfg.nix.enable {
          runtimePkgs = [
            cfg.nix.package
          ];
          specs.nix = {
            data = null;
            config =
              # lua
              ''
                vim.lsp.enable("nil_ls")
              '';
          };
        })
      ];
    }
  );
}
