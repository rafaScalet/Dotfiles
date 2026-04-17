{
  pkgs,
  lib,
  config,
  inputs,
  ...
}:
{
  imports = [ inputs.home-manager.nixosModules.default ];

  programs.bat = {
    enable = true;
    extraPackages = with pkgs.bat-extras; [
      batman
    ];
  };

  home-manager.users.scalet.xdg.configFile."bat" = {
    source = ../config/bat;
    recursive = true;
  };

  environment.variables = {
    MANPAGER = "env BATMAN_IS_BEING_MANPAGER=yes batman";
    MANROFFOPT = "-c";
  };

  environment.shellAliases = {
    cat = "bat -P";
  };
}
