{
  pkgs,
  lib,
  config,
  ...
}:
{
  programs.fish = {
    enable = true;
    useBabelfish = true;
  };

  environment.systemPackages =
    with pkgs.fishPlugins;
    [
      autopair
      git-abbr
      plugin-sudope
      puffer
    ]
    ++ [ pkgs.babelfish ];
}
