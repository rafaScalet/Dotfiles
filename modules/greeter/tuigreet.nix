{
  pkgs,
  ...
}:
{
  services.displayManager.enable = true;
  # services.greetd = {
  #   enable = true;
  #   settings = {
  #     default_session = {
  #       command = /* bash */ ''
  #         ${pkgs.tuigreet}/bin/tuigreet \
  #           --asterisks \
  #           --remember \
  #           --remember-user-session \
  #           --time \
  #           --cmd niri-session
  #       '';
  #       user = "greeter";
  #     };
  #   };
  # };
}
