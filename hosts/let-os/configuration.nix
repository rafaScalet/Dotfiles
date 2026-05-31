{
  pkgs,
  host,
  inputs,
  ...
}:
{
  imports = [
    ./hardware-configuration.nix
    inputs.home-manager.nixosModules.default
  ];

  home-manager.useGlobalPkgs = true;
  home-manager.useUserPackages = true;
  home-manager.backupFileExtension = "backup";
  home-manager.users.scalet.home.stateVersion = "25.05";

  boot = {
    loader.systemd-boot.enable = true;
    loader.efi.canTouchEfiVariables = true;

    initrd.systemd.enable = true;

    plymouth.enable = true;
  };

  nixpkgs.config.allowUnfree = true;

  nix.settings = {
    experimental-features = [
      "nix-command"
      "flakes"
      "pipe-operators"
    ];
    trusted-users = [ "scalet" ];
    use-xdg-base-directories = true;
  };

  networking = {
    hostName = host;

    networkmanager.enable = true;

    firewall.enable = true;
  };

  time.timeZone = "America/Sao_Paulo";

  i18n = {
    defaultLocale = "pt_BR.UTF-8";
    extraLocales = [
      "en_US.UTF-8/UTF-8"
      "pt_BR.UTF-8/UTF-8"
    ];
  };

  console.keyMap = "br-abnt2";

  nix.nixPath = [ "nixpkgs=${inputs.nixpkgs}" ];

  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };

  services.libinput.enable = true;

  services.openssh.enable = true;

  services.upower.enable = true;

  services.ratbagd.enable = true;

  services.power-profiles-daemon.enable = true;

  users.users.scalet = {
    isNormalUser = true;
    description = "Rafael Scalet de Lima";
    extraGroups = [
      "wheel"
      "video"
      "audio"
      "input"
      "disk"
      "networkmanager"
    ];
    hashedPassword = "$y$j9T$JsOBDwIjHYVI6ca7HGznT1$6tuhxbT1Ip6c31s/T2URx894FeyH4xEj199N4K85M38";
  };

  programs.mtr.enable = true;

  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = true;
  };

  swapDevices = [
    {
      device = "/swapfile";
      size = 16 * 1024;
    }
  ];

  environment.systemPackages = with pkgs; [
    wev
    brave
    evtest
    wl-clipboard
    brightnessctl
    fd
    ripgrep
    ripgrep-all
    tlrc
    bottom
    unzip
    atuin
    trash-cli
    obsidian
    planify
    resources
    cliphist
    nixd
    piper
    file-roller
    ouch
    jq
    dasel
    yq-go
  ];

  virtualisation = {
    podman = {
      enable = true;
      dockerCompat = true;
    };
  };

  hardware.bluetooth.enable = true;

  services.atuin.enable = true;

  system.stateVersion = "25.11";
}
