{ ... }:
{
  programs.bash = {
    enable = true;
    blesh.enable = true;
  };

  environment.sessionVariables = {
    HISTFILE = "$XDG_DATA_HOME/bash_history";
  };
}
