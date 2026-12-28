{ pkgs, ... }:

{
  # Core standalone WM companion apps
  home.packages = with pkgs; [
    imv
    mpv
    zathura
    pwvucontrol
    nwg-displays
    btop
    ripgrep
    fd
    eza
    bat
  ];
}
