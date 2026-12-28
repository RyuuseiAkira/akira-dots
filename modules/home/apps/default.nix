{ lib, hostVars, ... }:

{
  imports = [
    ./core.nix
    ./fastfetch.nix
    ./git.nix
    ./kitty.nix
    ./luciole.nix
    ./zsh.nix
  ]
  ++ lib.optionals hostVars.features.fcitx5Unikey [ ./fcitx5.nix ]
  ++ lib.optionals hostVars.features.personalApps [ ./personal.nix ];
}
