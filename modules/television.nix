{
  pkgs,
  lib,
  config,
  inputs,
  ...
}:
{
  imports = [ inputs.home-manager.nixosModules.default ];

  programs.television = {
    enable = true;
    enableBashIntegration = true;
  };

  environment.systemPackages = with pkgs; [ nix-search-tv ];

  home-manager.users.scalet.xdg.configFile."television" = {
    source = ../config/television;
    recursive = true;
  };
}
