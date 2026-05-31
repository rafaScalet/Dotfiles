{ inputs, ... }:
{
  imports = [ inputs.nixcord.nixosModules.default ];

  programs.nixcord = {
    enable = true;
    user = "scalet"; # Needed for system-level config
    quickCss = # css
      ''@import url("https://catppuccin.github.io/discord/dist/catppuccin-mocha-blue.theme.css");'';
    config = {
      useQuickCss = true;
      frameless = true;
    };
  };
}
