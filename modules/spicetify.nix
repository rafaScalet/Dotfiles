{ pkgs, inputs, ... }:
{
  imports = [ inputs.spicetify.nixosModules.default ];

  nix.settings = {
    extra-substituters = [ "https://spicetify-nix.cachix.org" ];
    extra-trusted-public-keys = [
      "spicetify-nix.cachix.org-1:jjnwULkvMdu0E5KGBbtgrISEfDdJTGSZ4ATkiFzZn5I="
    ];
  };

  nixpkgs.overlays = [
    (_: _: { spicetify = inputs.spicetify.legacyPackages.${pkgs.stdenv.hostPlatform.system}; })
  ];

  programs.spicetify = {
    enable = true;
    theme = pkgs.spicetify.themes.catppuccin;
    colorScheme = "mocha";
  };
}
