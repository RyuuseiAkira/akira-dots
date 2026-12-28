{ lib, hostVars, ... }:

{
  imports = [
    ./bootloader.nix
    ./core.nix
    ./fonts.nix
    ./niri.nix
    ./users.nix
  ]
  ++ lib.optionals (hostVars.features.niriCursorDrag or false) [ ./keyd.nix ];
}
