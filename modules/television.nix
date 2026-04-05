{
  pkgs,
  lib,
  config,
  ...
}:
{
  programs.television = {
    enable = true;
    enableBashIntegration = true;
  };

  environment.systemPackages = with pkgs; [ nix-search-tv ];
}
