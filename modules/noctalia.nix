{ inputs, ... }:

{
  imports = [ inputs.noctalia.homeModules.default ];

  programs.noctalia = {
    enable = true;
    systemd.enable = true;

    settings = {
      bar.default = { 
        position = "bottom";
        background_opacity = 0.75;
        margin_edge = 15;
        thickness = 42;
        scale = 0.90;
        padding = 12;
        margin_ends = 140;
        start  = ["workspaces"];
        center = ["clock"];
        end    = ["tray" "notifications" "clipboard" "network" "bluetooth" "volume" "brightness" "battery" "control-center" "session"];
      };

      wallpaper.enabled = true;
      theme.source = "wallpaper";

      backdrop = {
        enabled = true;
        blur_intensity = 0.5;    # 0.0 = no blur, 1.0 = maximum blur
        tint_intensity = 0.3;    # 0.0 = no tint, 1.0 = fully opaque tint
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
