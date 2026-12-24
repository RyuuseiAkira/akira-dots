{ inputs, lib, hostVars, ... }:

{
  imports = [
    ./desktop.nix
    ./niri.nix
    ./noctalia.nix
    ./kitty.nix
    ./zsh.nix
    ./apps-core.nix
    inputs.luciole.homeModules.default
  ]
  ++ lib.optionals hostVars.features.fcitx5Unikey [ ./fcitx5.nix ]
  ++ lib.optionals hostVars.features.personalApps [ ./apps-personal.nix ];

  home.stateVersion = hostVars.stateVersion;
}
