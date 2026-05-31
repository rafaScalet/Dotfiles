{ ... }:
{
  programs.thunderbird = {
    enable = true;
    policies = {
      ExtensionSettings = {
        "{f6d05f0c-39a8-5c4d-96dd-4852202a8244}" = {
          installation_mode = "force_installed";
          install_url = "https://github.com/catppuccin/thunderbird/raw/refs/heads/main/themes/mocha/mocha-blue.xpi";
        };
      };
    };
  };
}
