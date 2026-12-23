{ inputs, ... }:

let
  barPreset = import ./noctalia-bars/akirabar.nix;
in
{
  imports = [ inputs.noctalia.homeModules.default ];

  programs.noctalia = {
    enable = true;
    systemd.enable = true;

    settings = barPreset // {
      plugins = {
        enabled = [

        ];
        auto_update = "all";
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
        ];
      };
    };
  };
}
