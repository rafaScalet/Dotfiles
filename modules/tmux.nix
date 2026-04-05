{
  pkgs,
  config,
  lib,
  inputs,
  ...
}:
let
  tpack = pkgs.buildGoModule rec {
    pname = "tpack";
    version = "0.8.2";

    src = pkgs.fetchFromGitHub {
      owner = "tmuxpack";
      repo = "tpack";
      rev = "main";
      hash = "sha256-LeXMFwy8IsOnG6W0x1Cu1EDHuNPIIyDQkjqfRBZEgFk=";
    };

    vendorHash = "sha256-UJI/51ZXgslDKTBl8QZ9oq3irwzw7kabn+qLVRR9kkk=";

    doCheck = false;

    nativeBuildInputs = [ pkgs.installShellFiles ];

    postInstall = ''
      installShellCompletion --cmd tpack \
        --bash <($out/bin/tpack completion bash) \
        --zsh <($out/bin/tpack completion zsh) \
        --fish <($out/bin/tpack completion fish)
    '';
  };

  tmux-snaglord = pkgs.rustPlatform.buildRustPackage rec {
    pname = "tmux-snaglord";
    version = "0.1.5";

    src = pkgs.fetchFromGitHub {
      owner = "raine";
      repo = "tmux-snaglord";
      rev = "main";
      hash = "sha256-/Cr0cQF45FAh6kNA/qtCRu28ez/iXzdjRgqWRQst7xE=";
    };

    cargoHash = "sha256-3GASZJEaF14ZSM8w4BQEi/jCBxfAevsFeFBayKFnoaM=";
  };
in
{
  imports = [ inputs.home-manager.nixosModules.default ];

  programs.tmux.enable = true;

  # bash
  programs.bash.interactiveShellInit = ''
    if [ -z "$TMUX" ] && [ -n "$DISPLAY" ]; then
      sesh connect Default
    fi   
  '';

  environment.systemPackages = with pkgs; [
    sesh          # a cool session manager for tmux, basically what I do with shell script
    zoxide        # dependecy of sesh, I don't use zoxide at all
    tpack         # a better plugin manager for tmux
    tmux-snaglord # copy commands outputs within tmux
  ];

  home-manager.users.scalet.xdg.configFile."tmux" = {
    source = ../config/tmux;
    recursive = true;
  };
}
