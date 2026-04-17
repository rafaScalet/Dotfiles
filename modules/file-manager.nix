{
  pkgs,
  lib,
  config,
  inputs,
  ...
}:
{
  imports = [ inputs.home-manager.nixosModules.default ];

  programs.yazi.enable = true;

  programs.nautilus-open-any-terminal.enable = true;

  environment.systemPackages = with pkgs; [ nautilus ];

  home-manager.users.scalet.xdg.configFile."yazi" = {
    source = ../config/yazi;
    recursive = true;
  };
}
