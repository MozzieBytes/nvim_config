{ self, ... }:
{
  flake.homeManagerModules.neovim =
    { config, lib, ... }:
    {
      imports = [ self.wrappers.neovim-wrapped.install ];
      wrappers.neovim-wrapped.enable = lib.mkDefault true;
      home.sessionVariables.EDITOR = lib.mkIf config.wrappers.neovim-wrapped.enable (
        lib.mkDefault (lib.getExe config.wrappers.neovim-wrapped.wrapper)
      );
    };
}
