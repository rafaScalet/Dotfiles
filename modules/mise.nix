{
  pkgs,
  lib,
  config,
  inputs,
  ...
}:
{
  imports = [ inputs.home-manager.nixosModules.default ];

  environment.systemPackages = [
    pkgs.mise
  ];

  home-manager.users.scalet.xdg.configFile."mise" = {
    source = ../config/mise;
    recursive = true;
  };
}
