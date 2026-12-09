{ inputs, ... }:
{

  imports = with inputs; [
    treefmt-nix.flakeModule
    git-hooks.flakeModule
    wrapper-modules.flakeModules.wrappers
  ];
  systems = [
    "x86_64-linux"
    "aarch64-linux"
    "aarch64-darwin"
  ];
  perSystem = { config, pkgs, ... }: {
    pre-commit.settings.hooks.nixfmt.enable = true;
    treefmt = {
      projectRootFile = "flake.nix";
      programs = {
        stylua.enable = true;
        stylua.settings = {
          indent_type = "Spaces";
          indent_width = 2;
        };
        nixfmt.enable = true;
        mdformat.enable = true;
        jsonfmt.enable = true;
      };
      settings.global.excludes = [
        ".envrc"
      ];
    };
    devShells.default = pkgs.mkShell {
      buildInputs = with pkgs; [
        lua
        lua-language-server
        nil
      ];
      packages = config.pre-commit.settings.enabledPackages;
      shellHook = config.pre-commit.shellHook;
    };
  };
}
