{
  pkgs,
  lib,
  config,
  inputs,
  ...
}:
{
  imports = [ inputs.home-manager.nixosModules.default ];

  programs.git.enable = true;

  programs.lazygit.enable = true;

  environment.systemPackages = with pkgs; [
    emojify
    diffnav
    delta
    gh
    glab
  ];

  home-manager.users.scalet.xdg.configFile."git" = {
    source = ../config/git;
    recursive = true;
  };

  home-manager.users.scalet.xdg.configFile."lazygit" = {
    source = ../config/lazygit;
    recursive = true;
  };
}
