{ inputs, ... }:

{
  imports = [ inputs.noctalia.homeModules.default ];

  programs.noctalia = {
    enable = true;
    systemd.enable = true;

    settings = {
      bar.default = {
        font_family = "JetBrainsMono Nerd Font Propo";
        font_weight = 700; # Bold
        font_scale = 1.0;
        position = "bottom";
        shadow = false;
        background_opacity = 0.85;
        radius = 12;
        margin_edge = 12;
        thickness = 44;
        scale = 0.90;
        padding = 12;
        margin_ends = 121;
        start = [ "workspaces" "group:left-drawer" ];
        center = [ "clock" ];
        end = [ "group:right-drawer" "privacy" "volume" "battery" "session" ];
        capsule_group = [
          {
            id = "left-drawer";
            members = [ "left-drawer-arrow" "notifications" "media" ];
            opacity = 0.0;
            accordion = true;
            accordion_direction = "end";
            accordion_duration = 500;
          }
          {
            id = "right-drawer";
            members = [ "right-drawer-arrow" "tray" "clipboard" "network" "bluetooth" "caffeine" "brightness" ];
            opacity = 0.0;
            accordion = true;
            accordion_direction = "start";
            accordion_duration = 500;
          }
        ];
      };

      widget = {
        left-drawer-arrow = {
          type = "custom_button";
          glyph = "arrow-right";
        };
        right-drawer-arrow = {
          type = "custom_button";
          glyph = "arrow-left";
        };
        clock.format = "{:%I:%M %p}";
        privacy.hide_inactive = true;
        brightness.actions = {
          scroll_up = "brightness-up 1%";
          scroll_down = "brightness-down 1%";
        };
        volume = {
          show_label = true;
          hide_label_when_muted = true;
          actions = {
            left = "panel-toggle control-center audio";
            middle = "volume-mute";
            scroll_up = "volume-up 5%";
            scroll_down = "volume-down 5%";
          };
        };
        workspaces = {
          colorize_icons = false;
          style = "focus_hint";
          show_labels = false;
          show_icons = true;
          separator = "";
          separator_color = "on_surface";
          label_source = "id";
          max_label_chars = 2;
          show_tooltip = true;
          labels_only_when_occupied = true;
          hide_when_empty = false;
          pill_scale = 1.0;
          active_pill_size = 2.2;
          inactive_pill_size = 1.0;
          focused_color = "primary";
          occupied_color = "secondary";
          empty_color = "surface_container";
          urgent_color = "error";
          change_color_on_hover = true;
          focused_output_only = false;
        };
        network = {
          show_label = false;
          peek = true;
          peek_delay_ms = 100;
          vpn_status = "both";
          show_vpn_label = false;
        };
      };

      plugins = {
        enabled = [

        ];
        auto_update = "all";
      };

      wallpaper.enabled = true;
      theme.source = "wallpaper";

      backdrop = {
        enabled = true;
        blur_intensity = 0.5;
        tint_intensity = 0.3;
      };

      osd.kinds.lock_keys = false;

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
        ];
      };
    };
  };
}
