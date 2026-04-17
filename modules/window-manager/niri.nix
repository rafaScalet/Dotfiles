{
  pkgs,
  config,
  lib,
  inputs,
  ...
}:
{
  imports = [ inputs.home-manager.nixosModules.default ];

  programs.niri.enable = true;

  environment.systemPackages = with pkgs; [
    nirius
    xwayland-satellite
  ];

  home-manager.users.scalet.xdg.configFile."niri" = {
    source = ../../config/niri;
    recursive = true;
  };
}
