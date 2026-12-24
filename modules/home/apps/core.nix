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
    fastfetch
    ripgrep
    fd
    eza
    bat
  ];
}
