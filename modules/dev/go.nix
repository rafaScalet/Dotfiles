{ ... }:
{
  environment.sessionVariables = rec {
    GOPATH = "$XDG_DATA_HOME/go";
    GOBIN = "${GOPATH}/bin";
  };

  environment.extraInit = /* bash */ ''
    export PATH="$PATH:$GOBIN"
  '';
}
