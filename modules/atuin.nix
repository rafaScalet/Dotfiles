{ pkgs, inputs, ... }:
{
  imports = [ inputs.home-manager.nixosModules.default ];

  services.atuin.enable = true;

  environment.systemPackages = with pkgs; [ atuin ];

  programs.bash.interactiveShellInit = /* bash */ ''
    eval "$(atuin init bash)"
  '';

  home-manager.users.scalet.xdg.configFile.atuin = {
    source = ../config/atuin;
    recursive = true;
  };
}
