{
  pkgs,
  ...
}:
let
  dotnet-install = pkgs.stdenv.mkDerivation {
    name = "dotnet-install";

    src = pkgs.fetchFromGitHub {
      owner = "dotnet";
      repo = "install-scripts";
      rev = "e8d5b1aed574e06d8e0bbdd5270e566d804493a8";
      sha256 = "sha256-Vv30H4+0SVoXObzL8uIXNwWZh8FLB14mQfbGryWxIAM=";
    };

    installPhase = ''
      mkdir -p $out/bin
      cp src/dotnet-install.sh $out/bin/dotnet-install
      chmod +x $out/bin/dotnet-install
    '';
  };
in
{
  environment.systemPackages = [ dotnet-install ];

  environment.variables = rec {
    DOTNET_ROOT = "$XDG_DATA_HOME/dotnet";
    DOTNET_INSTALL_DIR = DOTNET_ROOT;
    DOTNET_CLI_HOME = DOTNET_ROOT;
    DOTNET_SKIP_FIRST_TIME_EXPERIENCE = 1;
    DOTNET_CLI_TELEMETRY_OPTOUT = 1;
  };

  environment.extraInit = /* bash */ ''
    export PATH="$PATH:$DOTNET_ROOT"
  '';
}
