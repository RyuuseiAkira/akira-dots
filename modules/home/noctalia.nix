{
  config,
  inputs,
  lib,
  pkgs,
  ...
}:

let
  barPreset = import ./noctalia-bars/akirabar.nix;

  # Noctalia saves the wallpaper path, so it must not be a /nix/store path that changes.
  face = "${config.xdg.dataHome}/wallpapers/face";

  # Swaps the light and dark face with the theme. Any other wallpaper is left alone.
  followMode = "${pkgs.writeShellScript "face-wallpaper" ''
    case "$(noctalia msg wallpaper-get)" in
      ${face}-*.png) noctalia msg wallpaper-set "${face}-$(noctalia msg theme-mode-get).png" ;;
    esac
  ''}";
in
{
  imports = [ inputs.noctalia.homeModules.default ];

  programs.noctalia = {
    enable = true;
    systemd.enable = true;
    customPalettes.Akira = import ./noctalia-palettes/akira.nix;

    settings = lib.recursiveUpdate barPreset {
      plugins = {
        enabled = [ "akira/dots" ];
        auto_update = "all";
      };

      shell = {
        polkit_agent = true;
        greeter_sync.auto_sync = true;
      };

      idle.behavior = {
        lock = {
          enabled = true;
          timeout = 500.0;
          action = "lock";
        };
        screen-off = {
          enabled = true;
          timeout = 760.0;
          action = "screen_off";
        };
        lock-and-suspend = {
          enabled = true;
          timeout = 1100.0;
          action = "lock_and_suspend";
        };
      };

      wallpaper.enabled = true;
      wallpaper.default.path = "${face}-light.png";
      hooks.started = followMode;
      hooks.theme_mode_changed = followMode;
      theme.source = "custom";
      theme.custom_palette = "Akira";
      theme.mode = "light";

      backdrop = {
        enabled = true;
        blur_intensity = 0.0;
        tint_intensity = 0.3;
      };

      theme.templates = {
        enable_builtin_templates = true;
        builtin_ids = [
          "gtk3"
          "gtk4"
          "kcolorscheme"
          "qt"
          "cava"
          "niri"
          "btop"
          "kitty"
          "luciole"
        ];
        enable_community_templates = true;
        community_ids = [
          "vscode"
          "fcitx5"
          "fzf"
        ];
      };
    };
  };

  xdg.dataFile."noctalia/plugins/dots".source = ./noctalia-plugins/dots;
  xdg.dataFile."wallpapers".source = ./wallpapers;
}
