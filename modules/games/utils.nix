{ pkgs, ... }:
{
  hardware = {
    graphics = {
      enable = true;
      enable32Bit = true;
    };

    xpadneo.enable = true;
  };

  environment.systemPackages = with pkgs; [
    mangohud
    jstest-gtk
    protonplus
  ];
}
