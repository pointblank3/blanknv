{ inputs, ... }:
{
  systems = [
    "x86_64-linux"
    "riscv64-linux"
    "aarch64-linux"
    "aarch64-darwin"
  ];

  imports = [
    inputs.flake-parts.flakeModules.modules
  ];

  perSystem = { pkgs, self', ... }: {
    devShells.default = pkgs.mkShell {
      packages = [
        pkgs.opencode
        self'.packages.neovim
      ];
    };
  };
}
