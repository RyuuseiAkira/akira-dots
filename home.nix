{ config, inputs, pkgs, ... }:

{
  imports = [
    ./modules/noctalia.nix
    ./modules/fcitx5.nix
    inputs.luciole.homeModules.default
  ];

  home.stateVersion = "26.05";
  home.packages = [
    pkgs.nerd-fonts.jetbrains-mono
    pkgs.xwayland-satellite
    pkgs.brightnessctl
    pkgs.adw-gtk3
    pkgs.gtk3
    pkgs.gtk4
    pkgs.kdePackages.kcolorscheme
    pkgs.qt6Packages.qt6ct
    
    pkgs.btop
    pkgs.fastfetch
    pkgs.codex
    pkgs.antigravity-cli

    # apps
    pkgs.discord
    pkgs.vscodium
    pkgs.nwg-displays
    pkgs.google-chrome
  ];

  fonts.fontconfig.enable = true;
  dconf.settings."org/gnome/desktop/interface".gtk-theme = "adw-gtk3-dark";

  qt = {
    enable = true;
    platformTheme = {
      name = "qt6ct";
      package = pkgs.qt6Packages.qt6ct;
    };
  };

  programs.kitty = {
    enable = true;
    extraConfig = ''
      include ${config.xdg.configHome}/kitty/themes/noctalia.conf
    '';
    settings = {
      cursor_shape = "beam";
      cursor_trail = 1;
      confirm_os_window_close = 0;
      window_padding_width = 5;
    };
  };

  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    shellAliases = {
      c = "clear";
      test = ''sudo nixos-rebuild test --flake "path:$HOME/.config/nixos#nixos"'';
      switch = ''sudo nixos-rebuild switch --flake "path:$HOME/.config/nixos#nixos"'';
      update = ''sudo nix flake update --flake "path:$HOME/.config/nixos" && sudo nixos-rebuild switch --flake "path:$HOME/.config/nixos#nixos"'';
    };

    history = {
      size = 10000;
      path = "$HOME/.zsh_history";
      ignoreAllDups = true;
    };
    oh-my-zsh = {
      enable = true;
      custom = "${pkgs.spaceship-prompt}/share/zsh";
      theme = "spaceship";
      plugins = [
        "git"
      ];
    };
  };

  programs.luciole = {
    enable = true;
    settings = {
      browser = {
        view_mode = "grid";
        show_hidden = false;
      };
    };
  };
}
