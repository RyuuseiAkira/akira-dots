---
version: 1
slug: "modules-noctalia-nix"
primary_target: "modules/noctalia.nix"
related_targets: []
---

# Surface Brief: Noctalia Bottom Bar & Shell Chrome

- **Target**: `/home/akira/.config/nixos/modules/noctalia.nix`
- **Visitor Mode**: Operate (persistent Linux Wayland desktop status bar on Niri, `eDP-1` `1920×1080 @ 1.1×`)
- **Audience & Job**: Akira during daily coding and browsing — instant peripheral glanceability for workspace position, clock, volume, battery, and session controls, plus one-gesture scroll-wheel volume/brightness and hover-revealed secondary utilities.
- **Constraints**: Modify `/home/akira/.config/nixos/modules/noctalia.nix` only; keep `theme.source = "wallpaper"`, `home.nix`, and all Niri `.kdl` configs untouched; pass `noctalia config validate` with zero errors or warnings; never copy this contract into `modules/noctalia.nix`.

## Direction contract

- **THESIS**: A flush, opaque Vignelli civic wayfinding band anchored to the bottom edge — refuses the category-default floating frosted pill bar with soft rounded capsules.
- **OWN-WORLD**: Dynamic wallpaper semantic roles (`theme.source = "wallpaper"`) on a dense matte `0.96` `surface` ground with a `1px` `outline_variant` perimeter hairline, `0px` square geometry across bar and solid Noctalia panels/OSDs/toasts/avatars (`corner_radius_scale = 0.0`, `circular_avatar = false`), `JetBrainsMono Nerd Font Propo` `700`/`500` weight hierarchy, `1:1` square `regular` active workspace badge in solid `primary` with `"/"` route dividers, quarantined `surface_container_high` right telemetry bay with `on_surface_variant` divider (preserving ≥4.5:1 Material 3 contrast for `error` mute/warning states), high-contrast `error_container`/`on_error_container` privacy stamp, and solid `error` square session exit block.
- **STORY**: In one peripheral glance Akira reads focused workspace, 24h tabular time, volume %, battery %, and session control, adjusts volume via scroll wheel on the bay, and hovers into flat `200ms` accordion drawers (with descriptive chevron tooltips and uniform icon-only brightness/network/utility density) for notifications, media, tray, clipboard, network, bluetooth, caffeine, and brightness.
- **FIRST VIEWPORT**: Full-width `36px` flush bottom rail (`margin_edge = 0`, `margin_ends = 0`, `radius = 0`, `scale = 1.0`, `reserve_space = true`): left `1:1` `23×23px` `regular` square workspaces (`scale = 1.45`, `font_scale = 0.85`, `"/"` route dividers) + flat `left-drawer` (`chevron-right` with tooltip); centered bold `24h` tabular `clock` (`font_scale = 1.06`); right flat `right-drawer` (`chevron-left` with tooltip, `brightness.show_label = false`), inactive-hidden `privacy` alert stamp (`active_color = "on_error_container"` on `error_container`), bordered `surface_container_high` `telemetry` bay (`volume | battery` with `on_surface_variant` divider), and solid `error` square `session` block.
- **FORM**: Vignelli Subway Wayfinding Rail, position 3 of 7, `seed:23551e69b21f390a` (raised by `signals-instruments-split-flap-concourse` tabular stability, `emigre-bitmap-specimen` 700/500 weight hierarchy, `vernacular-ephemera-jet-age-ticket-wallet` non-vanishing `error` state stamping, and `rw-lexicon-shoulder-and-plate` quarantined color discipline).
- **FINISH**: unreviewed and undocumented is unfinished; this build ends with the finish review, the verdict, DESIGN.md, and every shipping raster carrying its provenance
