{ hostVars, ... }:

{
  imports = [
    ./desktop.nix
    ./niri.nix
    ./noctalia.nix
    ./apps
  ];

  home.stateVersion = hostVars.stateVersion;
}
