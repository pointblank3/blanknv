{ self, inputs, ... }:
{
  flake.lib = {
    withExtraConfigModule =
      pkgs: module:
      inputs.wrappers.wrappers.neovim.wrap {
        inherit pkgs;
        imports = [
          self.modules.neovim.main
          module
        ];
      };
  };
}
