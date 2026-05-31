{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    lutris
    heroic
    vinegar
  ];
}
