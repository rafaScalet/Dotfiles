{
  pkgs,
  lib,
  config,
  ...
}:
{
  programs.nh = {
    enable = true;
    flake = "/home/scalet/Dotfiles";
    clean = {
      enable = true;
      extraArgs = "--optimise --keep 10";
      dates = "daily";
    };
  };

  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      stdenv.cc.cc
      zlib
      openssl
      icu
      curl
    ];
  };

  environment.systemPackages = with pkgs; [
    gcc
    glibc
    gnumake
  ];
}
