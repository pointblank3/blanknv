{ moduleWithSystem, self, ... }:
{
  flake.modules.neovim.main = moduleWithSystem (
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
    {
      imports = [
        self.modules.neovim.lspServers
      ];

      options = {
        initLua = lib.mkOption {
          type = wlib.types.stringable;
          default = ./.;
        };
      };

      config = {
        package = inputs'.neovim-nightly.packages.default;
        settings.aliases = [
          "vi"
          "vim"
        ];

        settings.config_directory = config.initLua;

        runtimePkgs = [
          pkgs.wl-clipboard
        ];

        specs.init = {
          data = null;
          before = [ "MAIN_INIT" ];
          config = "require('init')";
        };

        specs.plugins = {
          data = [
            pkgs.vimPlugins.lz-n
            pkgs.vimPlugins.snacks-nvim
            pkgs.vimPlugins.oil-nvim
          ];
        };

        specs.lazyPlugins = {
          lazy = true;
          data = builtins.attrValues {
            inherit (pkgs.vimPlugins.nvim-treesitter)
              withAllGrammars # done
              ;

            inherit (pkgs.vimPlugins)
              conform-nvim # done
              gitsigns-nvim # done
              neogit # done
              plenary-nvim # no setup required
              nvim-surround # done
              blink-cmp # done
              blink-pairs # done
              blink-lib # no setup required
              lazydev-nvim # done
              mini-icons # done
              which-key-nvim # done
              nvim-surround-wk # done
              tmux-nvim # done
              vim-wordmotion # no setup required
              render-markdown-nvim # done
              nvim-lspconfig # done
              friendly-snippets # done
              nvim-ufo # done
              ;

            inherit (self'.packages) compile-mode;
          };
        };

        specs.catppuccin = {
          lazy = true;
          data = pkgs.vimPlugins.catppuccin-nvim;
          pname = "catppuccin";
        };

        lsp = {
          rust.enable = true;
          go.enable = true;
          zig.enable = true;
          python.enable = true;
          lua.enable = true;
          nix.enable = true;
        };
      };
    }
  );
}
