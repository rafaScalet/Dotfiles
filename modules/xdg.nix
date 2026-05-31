{
  pkgs,
  inputs,
  config,
  ...
}:
{
  imports = [ inputs.home-manager.nixosModules.default ];

  environment.sessionVariables = rec {
    XDG_CACHE_HOME = "$HOME/.cache";
    XDG_CONFIG_HOME = "$HOME/.config";
    XDG_DATA_HOME = "$HOME/.local/share";
    XDG_STATE_HOME = "$HOME/.local/state";

    # Not officially in the specification
    XDG_BIN_HOME = "$HOME/.local/bin";
    PATH = [
      "${XDG_BIN_HOME}"
    ];
  };

  xdg = {
    terminal-exec.enable = true;
    portal = {
      enable = true;
      extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
      config = {
        common = {
          default = [ "gtk" ];
        };
      };
    };
  };

  environment.systemPackages = with pkgs; [
    xdg-utils
    xdg-ninja
  ];

  home-manager.users.scalet.xdg = {
    enable = true;

    userDirs = {
      enable = true;
      setSessionVariables = true;
      createDirectories = true;
    };
  };
}
