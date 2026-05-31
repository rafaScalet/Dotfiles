{ pkgs, inputs, ... }:
{
  imports = [
    inputs.millennium.nixosModules.default
    inputs.home-manager.nixosModules.default
  ];

  nix.settings = {
    extra-substituters = [ "https://millennium.cachix.org" ];
    extra-trusted-public-keys = [
      "millennium.cachix.org-1:oA14n26+32iES+5wBwfPAGR0y4ixRSG4rLMHzFxDwqc="
    ];
  };

  programs = {
    steam = {
      enable = true;
      gamescopeSession.enable = true;
      extraPackages = with pkgs; [ bibata-cursors ];
    };

    gamemode.enable = true;
  };

  home-manager.users.scalet = {
    programs.steam.theme = pkgs.millenniumThemes.adwaita;

    programs.steam.millenniumConfig = {
      themes.conditions."adwaita" = {
        "Color Theme" = "catppuccin-mocha";
        "Color theme" = "catppuccin-mocha";
        "Keep pointer cursor for clickable elements" = "no";
      };
      # themes.conditions."adwaita-for-steam" = {
      #   "Color Theme" = "catppuccin-mocha";
      #   "Color theme" = "catppuccin-mocha";
      #   "Keep pointer cursor for clickable elements" = "no";
      # };
    };

    programs.steam.plugins = with pkgs.millenniumPlugins; [ extendium ];
  };
}
