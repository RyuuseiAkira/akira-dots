# Product

<!-- impeccable:product-schema 1 -->

## Platform

web

## Users

Akira — single primary user operating a personal NixOS Linux workstation (laptop `eDP-1` at `1920×1080`, `scale 1.1`, ~`1745×982` logical px) running the Niri scrollable-tiling Wayland compositor during daily coding, terminal, and web browsing sessions.

## Product Purpose

A declarative, reproducible NixOS + Home Manager desktop environment whose primary status surface is the Noctalia (`5.6.0`) desktop shell bar and companion shell chrome. Success means instant peripheral glanceability for workspace location, time, audio level, power state, and session controls, paired with low-friction mouse/scroll interaction and zero visual clutter while working in full-height tiled windows.

## Positioning

A fully declarative Wayland desktop shell configuration compiled from Nix (`modules/noctalia.nix`) to validated TOML (`~/.config/noctalia/config.toml`), coupling dynamic wallpaper-derived color roles (`theme.source = "wallpaper"`) with Niri's native scrollable tiling and layer compositing while keeping system chrome quiet and inspectable.

## Operating Context

- **Runtime environment**: Native Linux Wayland desktop (not a web DOM) — NixOS unstable + Home Manager (`stateVersion = "26.05"`), Niri compositor (`programs.niri.enable = true`), Noctalia shell `5.6.0` (rev `9821cc3`).
- **Display**: `eDP-1` `1920×1080@60.056` at `1.1×` scale (~`1745×982` logical px).
- **Daily operating behavior**: Always-visible bottom status bar reserving screen space (`position = "bottom"`, `reserve_space = true`, no auto-hide), tuned for fast glanceable status checks and scroll-wheel volume/brightness adjustments while coding and browsing.
- **Primary controls (always visible)**: `workspaces`, `clock`, `volume`, `battery`, `session`.
- **Secondary utilities (collapsible hover accordion drawers)**: `notifications`, `media`, `tray`, `clipboard`, `network`, `bluetooth`, `caffeine`, `brightness`, plus `privacy` (hidden when inactive).
- **Installed font**: `JetBrainsMono Nerd Font Propo` (`pkgs.nerd-fonts.jetbrains-mono` in `home.nix`).
- **Build & validation**: Home Manager validates generated TOML via `noctalia config validate` (`checkConfig = true`); live application uses `nixos-rebuild test` / `switch` on `path:/home/akira/.config/nixos#nixos`.

## Capabilities and Constraints

- **Scope boundary (confirmed)**: Redesign covers `/home/akira/.config/nixos/modules/noctalia.nix` (Noctalia bar and matching Noctalia shell chrome) ONLY.
- **Untouched boundaries (confirmed)**: Keep `theme.source = "wallpaper"`, `/home/akira/.config/nixos/home.nix`, and all Niri configuration files (`/home/akira/.config/nixos/niri/*.kdl` and `/home/akira/.config/niri/*.kdl`) untouched.
- **Preserved non-bar capabilities**: `systemd.enable`, installed plugins, `wallpaper.enabled = true`, `backdrop` blur/tint settings, `osd.kinds.lock_keys = false`, all `theme.templates` (`builtin_ids` and `community_ids`), `brightness` 1% scroll actions, `volume` click/middle-mute/5% scroll actions, `privacy.hide_inactive = true`, and `network` peek/VPN status.
- **Schema constraint**: All configuration keys, color roles (snake_case Material-style semantic roles derived from wallpaper), and Tabler glyph names must conform strictly to Noctalia `5.6.0` (`noctalia config validate`).
- **Runtime override note**: `/home/akira/.local/state/noctalia/settings.toml` persists UI-mutated keys (currently `bar.default.font_scale = 1.0`, `theme.wallpaper_scheme = "vibrant"`, `theme.mode = "dark"`), which override matching declarative keys at runtime unless cleared or aligned.

## Brand Commitments

- **Aesthetic family (user-pinned for bar redesign)**: Modernism.
- **Bar placement (user-pinned)**: Bottom edge, always visible, reserving space.
- **Palette authority (user-pinned)**: Wallpaper-driven dynamic theming (`theme.source = "wallpaper"`), using Noctalia's semantic wallpaper color roles rather than hardcoded static themes.

## Evidence on Hand

- Declarative system & Home Manager flake: `/home/akira/.config/nixos/flake.nix`, `/home/akira/.config/nixos/home.nix`, `/home/akira/.config/nixos/modules/noctalia.nix`.
- Niri compositor rules (read-only context): `/home/akira/.config/nixos/niri/{config,effects,layer-rules,layout,outputs,session,window-rules}.kdl`.
- Active runtime Noctalia state: `/home/akira/.config/noctalia/config.toml` and `/home/akira/.local/state/noctalia/settings.toml`.
- Installed Noctalia `5.6.0` schema & widget sources in Nix store (`/nix/store/32dvw9dnl37g9f8r924afrc48hq44w03-source`).
- Absence: No automated web browser preview exists because the surface renders on a live Wayland compositor via `nixos-rebuild`.

## Product Principles

1. **Glance before interaction**: Workspace position, clock, volume, battery, and session controls must read unambiguously in a single peripheral glance while coding.
2. **Quiet periphery, instant reach**: Secondary utilities stay tucked inside hover accordion drawers so the resting bar stays calm without sacrificing one-gesture access.
3. **Wallpaper-adaptive honesty**: Every surface, border, and foreground relies on Noctalia's semantic wallpaper color roles so contrast and legibility hold across changing wallpapers.
4. **Declarative fidelity**: Every visual decision compiles cleanly through NixOS Home Manager and passes `noctalia config validate` with zero Niri or `home.nix` churn.
