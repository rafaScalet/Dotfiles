{ inputs, pkgs, ... }:
{
  imports = [ inputs.home-manager.nixosModules.default ];

  environment.systemPackages = with pkgs; [ magnetic-catppuccin-gtk ];

  home-manager.users.scalet.xdg.configFile = {
    "gtk-3.0" = {
      source = ../config/gtk-3.0;
      recursive = true;
    };
    "gtk-4.0" = {
      source = ../config/gtk-4.0;
      recursive = true;
    };
  };
}
