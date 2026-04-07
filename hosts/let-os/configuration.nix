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

  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };

  services.libinput.enable = true;

  services.openssh.enable = true;

  services.upower.enable = true;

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

  programs.niri.enable = true;

  programs.neovim = {
    enable = true;
    viAlias = true;
    vimAlias = true;
  };

  programs.bat.enable = true;

  programs.mtr.enable = true;

  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = true;
  };

  environment.systemPackages = with pkgs; [
    nirius
    xwayland-satellite
    kitty
    brave
    nautilus
    evtest
    wl-clipboard
    brightnessctl
    fd
    ripgrep
    ripgrep-all
    tlrc
  ];

  hardware.bluetooth.enable = true;

  services.greetd = {
    enable = true;
    settings = {
      default_session = {
        command = # bash
          ''
            ${pkgs.tuigreet}/bin/tuigreet \
              --asterisks \
              --remember \
              --remember-user-session \
              --time \
              --cmd niri-session
          '';
        user = "greeter";
      };
    };
  };

  system.stateVersion = "25.11";
}
