{
  pkgs,
  lib,
  config,
  inputs,
  ...
}:
{
  imports = [ inputs.home-manager.nixosModules.default ];

  programs.neovim = {
    enable = true;
    viAlias = true;
    vimAlias = true;
  };

  environment.systemPackages = with pkgs; [
    tree-sitter
  ];

  home-manager.users.scalet.xdg.configFile."nvim" = {
    source = ../config/nvim;
    recursive = true;
  };
}
