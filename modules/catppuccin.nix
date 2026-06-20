{
  pkgs,
  inputs,
  ...
}:
{
  imports = [ inputs.catppuccin.nixosModules.default ];

  nix.settings = {
    extra-substituters = [ "https://catppuccin.cachix.org" ];
    extra-trusted-public-keys = [
      "catppuccin.cachix.org-1:noG/4HkbhJb+lUAdKrph6LaozJvAeEEZj4N732IysmU="
    ];
  };

  catppuccin = {
    enable = true;
    accent = "lavender";
    flavor = "mocha";
    tty.enable = true;
    plymouth.enable = true;
  };

  environment.systemPackages = with pkgs; [
    catppuccin-catwalk
    catppuccin-whiskers
    catppuccinifier-gui
  ];
}
