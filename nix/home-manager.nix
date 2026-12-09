{ lib, self, ... }:
{
  flake.homeManagerModules.neovim = {
    imports = [ self.wrappers.neovim-wrapped.install ];
    wrappers.neovim-wrapped.enable = lib.mkDefault true;
  };
}
