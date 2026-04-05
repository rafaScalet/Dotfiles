{
  pkgs,
  lib,
  config,
  ...
}:
{
  programs.git.enable = true;

  programs.lazygit.enable = true;

  environment.systemPackages = with pkgs; [
    emojify
    diffnav
    delta
    gh
    glab
  ];
}
