{
  pkgs,
  config,
  lib,
  inputs,
  ...
}:
{
  imports = [ inputs.home-manager.nixosModules.default ];

  programs.starship.enable = true;

  environment.systemPackages = [
    pkgs.starship
  ];

  home-manager.users.scalet.xdg.configFile."starship.toml".source = ../config/starship.toml;
}
