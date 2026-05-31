{
  pkgs,
  inputs,
  ...
}:
{
  imports = [ inputs.home-manager.nixosModules.default ];

  programs.yazi.enable = true;

  programs.nautilus-open-any-terminal = {
    enable = true;
    terminal = "kitty";
  };

  environment.systemPackages = with pkgs; [ nautilus ];

  services.gvfs.enable = true;

  home-manager.users.scalet.xdg.configFile."yazi" = {
    source = ../config/yazi;
    recursive = true;
  };
}
