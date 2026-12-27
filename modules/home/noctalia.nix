{ inputs, lib, ... }:

let
  barPreset = import ./noctalia-bars/akirabar.nix;
in
{
  imports = [ inputs.noctalia.homeModules.default ];

  programs.noctalia = {
    enable = true;
    systemd.enable = true;

    settings = lib.recursiveUpdate barPreset {
      plugins = {
        enabled = [

        ];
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
      theme.source = "wallpaper";
      theme.wallpaper_scheme = "m3-tonal-spot";

      backdrop = {
        enabled = true;
        blur_intensity = 0.5;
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
}
