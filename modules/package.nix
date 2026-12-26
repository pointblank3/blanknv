{ self, inputs, ... }:
{

  perSystem =
    { pkgs, ... }:
    let
      neovim = inputs.wrappers.wrappers.neovim.wrap {
        inherit pkgs;
        imports = [
          self.modules.neovim.main
        ];
      };
    in
    {
      packages = {
        inherit neovim;
        default = neovim;
      };
    };
}
