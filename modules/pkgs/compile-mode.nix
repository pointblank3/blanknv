{
  perSystem =
    { pkgs, ... }:
    {
      packages.compile-mode = pkgs.vimUtils.buildVimPlugin rec {
        pname = "compile-mode.nvim";
        version = "5.16.0";
        dependencies = [
          pkgs.vimPlugins.plenary-nvim
        ];

        src = pkgs.fetchFromGitHub {
          owner = "ej-shafran";
          repo = "compile-mode.nvim";
          rev = "v${version}";
          hash = "sha256-rVDVo734ig5eNsJ2/vMGllxOcgvJvI3tw6ApOZ6sl3o=";
        };
      };
    };
}
