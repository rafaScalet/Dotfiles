{ pkgs, inputs, ... }:
{
  imports = [ inputs.home-manager.nixosModules.default ];

  environment.systemPackages = with pkgs; [ kitty ];

  programs.foot.enable = true;

  home-manager.users.scalet.xdg.configFile.kitty = {
    source = ../config/kitty;
    recursive = true;
  };

  home-manager.users.scalet.xdg.configFile.foot = {
    source = ../config/foot;
    recursive = true;
  };
}
