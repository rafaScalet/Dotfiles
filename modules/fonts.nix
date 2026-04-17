{
  pkgs,
  config,
  lib,
  ...
}:
{
  fonts = {
    packages = with pkgs; [
      corefonts
      terminus_font
      material-design-icons
      nerd-fonts.symbols-only
      nerd-fonts.jetbrains-mono
    ];
    fontconfig = {
      enable = true;
      defaultFonts = {
        serif = [ "JetBrainsMono Nerd Font" ];
        sansSerif = [ "JetBrainsMono Nerd Font" ];
        monospace = [ "JetBrainsMono Nerd Font" ];
      };
    };
    fontDir.enable = true;
    enableDefaultPackages = true;
  };
}
