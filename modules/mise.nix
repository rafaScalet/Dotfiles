{
  pkgs,
  inputs,
  ...
}:
{
  imports = [ inputs.home-manager.nixosModules.default ];

  environment.systemPackages = [
    pkgs.mise
  ];

  home-manager.users.scalet.xdg.configFile."mise" = {
    source = ../config/mise;
    recursive = true;
  };

  programs.bash.interactiveShellInit = /* bash */ ''
    eval "$(mise activate bash)"
  '';
}
