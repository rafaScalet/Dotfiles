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

  xre = pkgs.rustPlatform.buildRustPackage rec {
    pname = "xre";
    version = "0.1.1";

    src = pkgs.fetchFromGitHub {
      owner = "wfxr";
      repo = "xre";
      rev = "c701d5e19d4e1f6e29f7ddb578528e885e1f4579";
      hash = "sha256-auK7A99QdIJehj0tsM2WH/QEcNktZddoG86zwXD4g4Q=";
    };

    cargoHash = "sha256-ZgPMMUc5nGJMDY3q3n+37Nv0kjRIARooHG2RxWI3o88=";
  };
in
{
  imports = [ inputs.home-manager.nixosModules.default ];

  programs.tmux.enable = true;

  programs.bash.interactiveShellInit = # bash
    ''
      if [ -z "$TMUX" ] && [ -n "$DISPLAY" ]; then
        sesh connect Default
      fi   
    '';

  environment.systemPackages = with pkgs; [
    sesh # a cool session manager for tmux, basically what I do with shell script
    zoxide # dependecy of sesh, I don't use zoxide at all
    tpack # a better plugin manager for tmux
    tmux-snaglord # copy commands outputs within tmux
    xre # cool regex manipulation tool, i don't know why it was there
  ];

  home-manager.users.scalet.xdg.configFile = {
    "tmux" = {
      source = ../config/tmux;
      recursive = true;
    };
    "sesh" = {
      source = ../config/sesh;
      recursive = true;
    };
  };
}
