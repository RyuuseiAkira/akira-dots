{ pkgs, ... }:

{
  # Personal / opinionated apps (toggle via features.personalApps in vars.nix)
  home.packages = with pkgs; [
    discord
    vscodium
    google-chrome
    codex
    antigravity-cli
  ];
}
