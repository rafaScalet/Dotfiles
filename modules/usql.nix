{ pkgs, inputs, ... }:
{
  imports = [ inputs.home-manager.nixosModules.default ];

  environment.systemPackages = with pkgs; [ usql ];

  home-manager.users.scalet.xdg.configFile."usql" = {
    source = ../config/usql;
    recursive = true;
  };
}
