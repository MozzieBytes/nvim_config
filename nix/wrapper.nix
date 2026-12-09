{
  flake.wrappers.neovim-wrapped = { wlib, pkgs, ... }: {
    imports = [ wlib.wrapperModules.neovim ];
    binName = "nvim";
    settings.config_directory = ../src;
    settings.aliases = [ "vim" ];
    runtimePkgs = with pkgs; [
      curl # nvim-treesitter parser downloads
      fd # Snacks picker file search
      git # Lazy.nvim plugin management and Git features
      gnutar # Extracts downloaded Tree-sitter parsers
      lazygit # Snacks lazygit integration
      ripgrep # Snacks picker grep
      trash-cli # Snacks explorer trash support
      tree-sitter # nvim-treesitter CLI
    ];
    runtimeLibs = [ pkgs.sqlite ]; # Snacks picker history/frecency database
  };
}
