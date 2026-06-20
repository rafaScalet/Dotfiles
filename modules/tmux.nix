{
  pkgs,
  inputs,
  ...
}:
let
  # tpack = pkgs.buildGoModule {
  #   pname = "tpack";
  #   version = "0.9.1";
  #
  #   src = pkgs.fetchFromGitHub {
  #     owner = "tmuxpack";
  #     repo = "tpack";
  #     rev = "8a98967c5880e882f8f2a858f8ef25e5425005e6";
  #     hash = "sha256-WBvvwyTdKZ331Pf+LaKjjtWBdsDplTDa05ygl/uYrx0=";
  #   };
  #
  #   vendorHash = "sha256-UJI/51ZXgslDKTBl8QZ9oq3irwzw7kabn+qLVRR9kkk=";
  #
  #   doCheck = false;
  #
  #   nativeBuildInputs = [ pkgs.installShellFiles ];
  #
  #   postInstall = ''
  #     installShellCompletion --cmd tpack \
  #       --bash <($out/bin/tpack completion bash) \
  #       --zsh <($out/bin/tpack completion zsh) \
  #       --fish <($out/bin/tpack completion fish)
  #   '';
  # };

  # tmux-snaglord = pkgs.rustPlatform.buildRustPackage {
  #   pname = "tmux-snaglord";
  #   version = "0.1.7";
  #
  #   src = pkgs.fetchFromGitHub {
  #     owner = "raine";
  #     repo = "tmux-snaglord";
  #     rev = "65550a9e6df93a8457ed36240f33a9cd78f683c3";
  #     hash = "sha256-WBvvwyTdKZ331Pf+LaKjjtWBdsDplTDa05ygl/uYrx0=";
  #   };
  #
  #   cargoHash = "sha256-QtW83eJ7B63rbgoZAbdmdMLlWm27uT4GfoFo7leFV20=";
  # };

  xre = pkgs.rustPlatform.buildRustPackage {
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

  programs.bash.interactiveShellInit = /* bash */ ''
    if [ -z "$TMUX" ] && [ -n "$DISPLAY" ]; then
      sesh connect Default
    fi   
  '';

  environment.systemPackages = with pkgs; [
    sesh # a cool session manager for tmux, basically what I do with shell script
    zoxide # dependecy of sesh, I don't use zoxide at all
    # tpack # a better plugin manager for tmux
    # tmux-snaglord # copy commands outputs within tmux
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
