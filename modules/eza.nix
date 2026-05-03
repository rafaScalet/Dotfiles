{
  pkgs,
  ...
}:
let
  base-eza = /* bash */ "eza --git --icons --oneline --group --group-directories-first --no-quotes --header --octal-permissions";
in
{
  environment.systemPackages = with pkgs; [ eza ];

  environment.shellAliases = {
    ls = "${base-eza}";
    ll = "${base-eza} --long";
    la = "${base-eza} --long --all";
  };
}
