{ config, inputs, pkgs, ... }:

{
  imports = [
    ./modules/noctalia.nix
    ./modules/fcitx5.nix
    inputs.luciole.homeModules.default
  ];

  home.stateVersion = "26.05";
  home.packages = [
    pkgs.xwayland-satellite
    pkgs.brightnessctl
    pkgs.btop
    pkgs.fastfetch
    pkgs.discord
    pkgs.vscodium
    pkgs.google-chrome
  ];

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
      # test = "sudo nixos-rebuild test --flake "path:$HOME/.config/nixos#nixos"";
      # switch = "sudo nixos-rebuild switch --flake "path:$HOME/.config/nixos#nixos"";
      # update = "sudo nixos-rebuild switch --flake "path:$HOME/.config/nixos#nixos" --upgrade";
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
