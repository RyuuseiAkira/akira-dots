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

  palette =
    name: accent: pkgs.writeText name (builtins.toJSON (import ./noctalia-palettes/akira.nix accent));
  defaultPalette = palette "akira.json" "#f0441c";
  paletteFile = "${config.xdg.configHome}/noctalia/palettes/Akira.json";

  # Tone 55 is as bright as the default orange, so every accent keeps the same contrast.
  paletteTemplate = palette "akira-template.json" "{{ palettes.primary.55.hex }}";
  accentTemplate = pkgs.writeText "accent-template.json" (
    builtins.toJSON (
      lib.genAttrs [ "light" "dark" ] (_: {
        source_color = "{{ colors.source_color.default.hex }}";
        primary = "{{ colors.source_color.default.hex | saturate 20 }}";
      })
    )
  );

  # Takes the accent from the wallpaper and leaves the rest of the palette alone.
  matchWallpaper = lib.getExe (
    pkgs.writeShellApplication {
      name = "match-wallpaper";
      runtimeInputs = with pkgs; [
        coreutils
        diffutils
        gnugrep
        util-linux
      ];
      text = ''
        exec 9> "$XDG_RUNTIME_DIR/match-wallpaper.lock"
        flock 9
        tmp=$(mktemp -d)
        trap 'rm -rf "$tmp"' EXIT

        # Read after taking the lock, so the newest wallpaper wins.
        wallpaper=$(noctalia msg wallpaper-get)
        new=${defaultPalette}
        # Noctalia reports #4285f4 for pictures without color; those keep the default accent.
        if [[ $wallpaper != ${face}-*.png ]] &&
          noctalia theme "$wallpaper" --scheme m3-content --both -r "${accentTemplate}:$tmp/accent.json" > /dev/null &&
          ! grep -qi '"source_color":"#4285f4"' "$tmp/accent.json" &&
          noctalia theme --theme-json "$tmp/accent.json" -r "${paletteTemplate}:$tmp/palette.json" > /dev/null; then
          new=$tmp/palette.json
        fi

        cmp -s "$new" "${paletteFile}" && exit
        install -Dm644 "$new" "${paletteFile}.new"
        mv "${paletteFile}.new" "${paletteFile}"
        noctalia msg config-reload
      '';
    }
  );
in
{
  imports = [ inputs.noctalia.homeModules.default ];

  programs.noctalia = {
    enable = true;
    systemd.enable = true;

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
      hooks.started = [
        followMode
        matchWallpaper
      ];
      hooks.theme_mode_changed = followMode;
      hooks.wallpaper_changed = matchWallpaper;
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

  # A plain file instead of customPalettes, because matchWallpaper rewrites it.
  home.activation.akiraPalette = lib.hm.dag.entryAfter [ "linkGeneration" ] ''
    [ -e "${paletteFile}" ] || run install -Dm644 ${defaultPalette} "${paletteFile}"
  '';
}
