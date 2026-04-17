{
  pkgs,
  lib,
  config,
  ...
}:
let
  dotnet-install = pkgs.stdenv.mkDerivation {
    name = "dotnet-install";

    src = pkgs.fetchFromGitHub {
      owner = "dotnet";
      repo = "install-scripts";
      rev = "main";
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
    DOTNET_SKIP_FIRST_TIME_EXPERIENCE = 1;
    DOTNET_CLI_TELEMETRY_OPTOUT = 1;
  };
}
