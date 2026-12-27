{ hostVars, ... }:

{
  imports = [
    ./desktop.nix
    ./niri.nix
    ./noctalia
    ./apps
  ];

  home.stateVersion = hostVars.stateVersion;
}
