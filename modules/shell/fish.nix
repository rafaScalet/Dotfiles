{ pkgs, inputs, ... }:
{
  imports = [ inputs.home-manager.nixosModules.default ];

  programs.fish = {
    enable = true;
    useBabelfish = true;
  };

  environment.systemPackages =
    with pkgs.fishPlugins;
    [
      autopair
      git-abbr
      plugin-sudope
      puffer
    ]
    ++ [ pkgs.babelfish ];

  home-manager.users.scalet.xdg.configFile.fish = {
    source = ../../config/fish;
    recursive = true;
  };
}
