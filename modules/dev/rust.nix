{
  pkgs,
  ...
}:
{
  environment.systemPackages = with pkgs; [
    rustup
    cargo-watch
    cargo-mommy
  ];

  environment.sessionVariables = {
    CARGO_HOME = "$XDG_DATA_HOME/cargo";
    RUSTUP_HOME = "$XDG_DATA_HOME/rustup";
  };

  environment.extraInit = /* bash */ ''
    export PATH="$PATH:$CARGO_HOME/bin"
  '';
}
