{ pkgs, ... }:
{
  programs.xonsh.enable = true;

  programs.zsh.enable = true;

  environment.systemPackages = [
    pkgs.nushell
  ];
}
