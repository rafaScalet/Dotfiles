{
  pkgs,
  lib,
  config,
  ...
}:
{
  programs.fish = {
    enable = true;
  };

  environment.systemPackages = with pkgs.fishPlugins; [
    autopair
    plugin-git
    git-abbr
    plugin-sudope
    puffer
  ];
}
