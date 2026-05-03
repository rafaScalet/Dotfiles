{
  pkgs,
  config,
  lib,
  inputs,
  ...
}:
{
  imports = [ inputs.home-manager.nixosModules.default ];

  home-manager.users.scalet.xdg.configFile."cspell" = {
    source = ../../config/cspell;
    recursive = true;
  };
}
