---
name: Noctalia Wayfinding Rail
description: Flush bottom-edge Vignelli wayfinding bar and 0px solid shell chrome for Niri Wayland, driven by dynamic wallpaper Material 3 semantic roles.
colors:
  primary: "var(--noctalia-primary)"
  on_primary: "var(--noctalia-on-primary)"
  surface: "var(--noctalia-surface)"
  surface_container_low: "var(--noctalia-surface-container-low)"
  surface_container_high: "var(--noctalia-surface-container-high)"
  outline_variant: "var(--noctalia-outline-variant)"
  on_surface: "var(--noctalia-on-surface)"
  on_surface_variant: "var(--noctalia-on-surface-variant)"
  hover: "var(--noctalia-hover)"
  on_hover: "var(--noctalia-on-hover)"
  error: "var(--noctalia-error)"
  on_error: "var(--noctalia-on-error)"
  error_container: "var(--noctalia-error-container)"
  on_error_container: "var(--noctalia-on-error-container)"
typography:
  title:
    fontFamily: "JetBrainsMono Nerd Font Propo, JetBrains Mono, monospace"
    fontSize: "14.84px"
    fontWeight: 700
    lineHeight: 1.2
    letterSpacing: "0em"
    fontFeature: "tnum"
  body:
    fontFamily: "JetBrainsMono Nerd Font Propo, JetBrains Mono, monospace"
    fontSize: "14px"
    fontWeight: 700
    lineHeight: 1.2
    letterSpacing: "0em"
  label:
    fontFamily: "JetBrainsMono Nerd Font Propo, JetBrains Mono, monospace"
    fontSize: "13.56px"
    fontWeight: 700
    lineHeight: 1
    letterSpacing: "0em"
  meta:
    fontFamily: "JetBrainsMono Nerd Font Propo, JetBrains Mono, monospace"
    fontSize: "14px"
    fontWeight: 500
    lineHeight: 1.2
    letterSpacing: "0em"
rounded:
  none: "0px"
spacing:
  edge: "0px"
  xs: "4px"
  privacy-pad: "6px"
  sm: "8px"
  session-pad: "9px"
  telemetry-pad: "10px"
components:
  bar-rail:
    backgroundColor: "{colors.surface}"
    textColor: "{colors.on_surface}"
    typography: "{typography.meta}"
    rounded: "{rounded.none}"
    padding: "0px 8px"
    height: "36px"
  workspace-block-active:
    backgroundColor: "{colors.primary}"
    textColor: "{colors.on_primary}"
    typography: "{typography.label}"
    rounded: "{rounded.none}"
    width: "23px"
    height: "23px"
  workspace-block-occupied:
    backgroundColor: "{colors.surface_container_high}"
    textColor: "{colors.on_surface}"
    typography: "{typography.label}"
    rounded: "{rounded.none}"
    width: "23px"
    height: "23px"
  workspace-block-empty:
    backgroundColor: "{colors.surface_container_low}"
    textColor: "{colors.on_surface}"
    typography: "{typography.label}"
    rounded: "{rounded.none}"
    width: "23px"
    height: "23px"
  clock-readout:
    textColor: "{colors.on_surface}"
    typography: "{typography.title}"
    rounded: "{rounded.none}"
    height: "28px"
  drawer-accordion:
    textColor: "{colors.on_surface_variant}"
    typography: "{typography.meta}"
    rounded: "{rounded.none}"
    padding: "0px 4px"
    height: "28px"
  privacy-stamp:
    backgroundColor: "{colors.error_container}"
    textColor: "{colors.on_error_container}"
    rounded: "{rounded.none}"
    padding: "0px 6px"
    height: "28px"
  telemetry-bay:
    backgroundColor: "{colors.surface_container_high}"
    textColor: "{colors.on_surface}"
    typography: "{typography.body}"
    rounded: "{rounded.none}"
    padding: "0px 10px"
    height: "28px"
  session-cap:
    backgroundColor: "{colors.error}"
    textColor: "{colors.on_error}"
    rounded: "{rounded.none}"
    padding: "0px 9px"
    height: "28px"
    width: "34px"
  shell-panel-surface:
    backgroundColor: "{colors.surface}"
    textColor: "{colors.on_surface}"
    typography: "{typography.body}"
    rounded: "{rounded.none}"
    padding: "14px"
---

# Design System: Noctalia Wayfinding Rail

## Overview

**Creative North Star: "Vignelli Subway Wayfinding Rail"**

Built for a single-user NixOS + Niri scrollable-tiling Wayland workstation (`eDP-1` `1920×1080` at `1.1×`, ~`1745×982` logical px), this system treats the desktop status surface as an architectural transit fascia rather than a floating translucent dock. Every structural decision stems from Massimo Vignelli's Modernist wayfinding discipline (`seed:23551e69b21f390a`, `Operate` mode), refined by four rejected challengers: tabular concourse stability (`signals-instruments-split-flap-concourse`), a binary 700/500 weight ladder (`emigre-bitmap-specimen`), non-vanishing semantic alert stamping (`vernacular-ephemera-jet-age-ticket-wallet`), and strict color quarantine (`rw-lexicon-shoulder-and-plate`).

At rest, the `36px` bottom rail reserves screen edge space continuously and presents only five glanceable anchors—workspace route squares, a centered `24h` tabular clock, a bordered right telemetry bay (`volume | battery`), and a solid session exit cap—while tucking secondary utilities inside flat `200ms` hover accordions. The shipped `modules/noctalia.nix` artifact rejects floating island margins, rounded pill capsules, compositor blur, drop shadows, circular avatars/album art, and static hardcoded themes; unlike the illustrative `assigned.html` direction sketch (which previewed static dark hexes, zero-padded `"01 / 02"` tags, `"VOL"`/`"BAT"` text prefixes, and inline drawer hint copy), the compiled Noctalia `5.6.0` configuration binds exclusively to dynamic wallpaper Material 3 semantic roles, `label_source = "id"`, glyph-plus-percentage telemetry, and `16px` chevron triggers with hover tooltips.

**Key Characteristics:**
- Flush edge-to-edge `36px` bottom-edge layer-shell rail (`margin_edge = 0`, `margin_ends = 0`, `reserve_space = true`, `auto_hide = false`).
- Strict `0px` orthogonal geometry across bar capsules, `23×23px` `1:1` square workspace blocks, panels, OSDs, notification toasts, avatars, and album art (`corner_radius_scale = 0.0`).
- Dynamic wallpaper color authority (`theme.source = "wallpaper"`, `mode = "dark"`, `wallpaper_scheme = "vibrant"` in `settings.toml`) with zero hardcoded hex values.
- Opaque matte surface stepping (`surface` at `0.96`, `surface_container_high`, `surface_container_low` at `0.55` alpha) paired with `1px` `outline_variant` borders and zero shadows or compositor blur.
- Single monospaced typeface (`JetBrainsMono Nerd Font Propo`) divided into a two-rung `700`/`500` weight ladder with `tnum` tabular numerals on the clock.
- Quiet peripheral drawers (`left-drawer` and `right-drawer` at `0.0` opacity, `200ms` reveal after `80ms` hover delay) exposing uniform `16px` icon-only secondary utilities.

## Colors

All color tokens resolve dynamically at runtime from the active desktop wallpaper through Noctalia's Material 3 palette generator (`theme.source = "wallpaper"`, resolved in `dark` mode with `vibrant` scheme in runtime `settings.toml`); no static hex codes exist in `modules/noctalia.nix`, and Secondary/Tertiary brand accents are omitted because only `primary` and `error` semantic accents are bound.

### Primary
- **Dynamic Wallpaper Primary** (`primary`, `var(--noctalia-primary)`): Solid fill for the currently focused workspace square (`workspaces.focused_color`), active `caffeine` inhibitor glyph, unread `notifications` indicator dot (`6px`), and `media` progress fill (`0.25` alpha).
- **On-Primary Ink** (`on_primary`, `var(--noctalia-on-primary)`): Automatic high-contrast label ink rendered inside the active workspace block (`WorkspacesWidget::onRoleForFill`).

### Neutral
- **Matte Bar & Chrome Ground** (`surface`, `var(--noctalia-surface)`): Base background for the `36px` bottom rail (`background_opacity = 0.96`), OSD popups (`0.96`), notification toasts (`0.96`), and solid shell panels (`transparency_mode = "solid"`).
- **Empty Workspace Recess** (`surface_container_low`, `var(--noctalia-surface-container-low)`): Quiet slot background for unoccupied workspace squares (`workspaces.empty_color`, painted at `0.55` fill alpha by Noctalia's workspace widget).
- **Quarantined Structural Plate** (`surface_container_high`, `var(--noctalia-surface-container-high)`): Solid tonal step behind occupied workspace squares (`workspaces.occupied_color`) and the bordered right-hand `telemetry` bay (`opacity = 1.0`).
- **Hairline Perimeter & Route Rule** (`outline_variant`, `var(--noctalia-outline-variant)`): `1px` (`border_width = 1.0`) borders on the bar perimeter, `telemetry` bay, shell panels, OSDs, and standard notification toasts, plus `"/"` workspace route dividers (`workspaces.separator_color`).
- **Primary Readout Ink** (`on_surface`, `var(--noctalia-on-surface)`): Default foreground for the centered `clock`, `telemetry` bay values (`volume`, `battery`), workspace numbers on occupied/empty squares, resting glyphs, and the `0.10` alpha hover tint overlay on bar widgets.
- **Quiet Metadata & Trigger Ink** (`on_surface_variant`, `var(--noctalia-on-surface-variant)`): Recessed foreground for `left-drawer-arrow` (`chevron-right`), `right-drawer-arrow` (`chevron-left`), the vertical `telemetry-sep` pipe (`|`), and unavailable `caffeine` state (`0.55` opacity).
- **Workspace Hover Fill & Ink** (`hover` / `on_hover`, `var(--noctalia-hover)` / `var(--noctalia-on-hover)`): Interactive hover pair applied to hovered workspace blocks when `workspaces.change_color_on_hover = true`.

### Semantic Status & Error
- **Signal Alert Vermilion** (`error`, `var(--noctalia-error)`): Quarantined exclusively for destructive/exit control and urgent fault states—solid `session` exit cap fill, `1px` `privacy` stamp border, `urgent` workspace block, `volume.mute_color`, `battery.warning_color` (`<= 10%` unplugged), and `3px` critical notification toast borders.
- **On-Error Cap Ink** (`on_error`, `var(--noctalia-on-error)`): High-contrast glyph and label ink inside the solid `session` exit block and urgent workspace squares.
- **Privacy Stamp Container & Ink** (`error_container` / `on_error_container`, `var(--noctalia-error-container)` / `var(--noctalia-on-error-container)`): Active `privacy` alert plate fill and `16px` capture glyph ink (`microphone`, `camera`, `screen-share`), hidden cleanly when zero captures are active (`hide_inactive = true`).

### Named Rules
**The Wallpaper Role Authority Rule.** Every surface, border, and ink binding in `modules/noctalia.nix` must reference Noctalia's snake_case Material 3 role tokens resolved from `theme.source = "wallpaper"`, never hardcoded static hex or RGB values.

**The Quarantined Signal Rule.** Chromatic accent fills on the resting rail are restricted to the single focused workspace (`primary`), the active privacy stamp (`error_container` + `error` border), and the right-edge `session` exit cap (`error`), leaving the rest of the rail strictly achromatic-neutral (`surface*`, `on_surface*`, `outline_variant`).

**The Non-Vanishing Fault Rule.** Muted audio (`volume.mute_color = "error"`, `hide_label_when_muted = false`) and low battery (`battery.warning_color = "error"`) keep their numeric percentage visible inside the `surface_container_high` telemetry bay and shift ink to `error` rather than hiding or dimming the readout.

## Typography

**Display Font:** None on the rail (companion shell headers inherit `JetBrainsMono Nerd Font Propo` at `20px` via `Style::fontSizeHeader`).
**Body Font:** `JetBrainsMono Nerd Font Propo` (system monospace fallback)
**Label/Mono Font:** `JetBrainsMono Nerd Font Propo` (declared identically on `bar.default.font_family` and `shell.font_family`)

**Character:** Every glyph and numeral on the bar and companion shell panels speaks in one strict geometric monospace voice, substituting crisp numeric proportion (`font_scale`) and a clean two-step `700`/`500` weight split for multi-font contrast.

### Hierarchy
- **Title / Clock Anchor** (`700`, `14.84px` (`14px` × `1.06` `font_scale`), `1.2` line-height, `tnum` OpenType feature): Centered `24h` time (`{:%H:%M}`) serving as the horizontal midpoint anchor of the bottom rail.
- **Body / Telemetry & Shell** (`700` active values / `500` shell & metadata, `14px` (`Style::fontSizeBody` × `1.0` `font_scale`), `1.2` line-height): `volume` (`700`) and `battery` (`700`) percentage readouts inside the telemetry bay, resting shell panel/OSD/toast body text (`500`), and `media` track titles (`500`, `max_length = 180`).
- **Label / Workspace Block IDs** (`700`, `13.56px` (`Style::fontSizeMini` `11px` × `1.45` `scale` × `0.85` `font_scale`), `1.0` line-height, `max_label_chars = 2`): Centered numeric workspace identifiers (`1`, `2`, `3`, ...) and `"/"` route dividers inside the `23×23px` workspace strip.
- **Metadata / Structural Separators** (`500`, `14px`, `1.2` line-height): Non-interactive `"|"` divider (`telemetry-sep`) and bar-inherited secondary labels so dividers never compete with bold numeric values.

### Named Rules
**The Binary Weight Ladder Rule.** Bar typography uses strictly `700` for primary glance anchors (`workspaces`, `clock`, `volume`, `battery`) and `500` for base metadata and separators (`bar.default.font_weight = 500`, `telemetry-sep`), with zero intermediate `600` or light `300` weights.

**The Tabular Time Discipline Rule.** The centered `clock` always formats `{:%H:%M}` with `tnum` tabular numerals at `font_scale = 1.06` (`14.84px`) and moves weekday/date detail (`{:%A, %d %b %Y}`) into the hover tooltip so digit changes never shift adjacent lanes.

## Layout

The bar docks flush against the bottom edge of `eDP-1` (`1920×1080` at `1.1×`, ~`1745×982` logical px) via Wayland layer-shell with `position = "bottom"`, `reserve_space = true`, `auto_hide = false`, `thickness = 36` logical px, `margin_edge = 0`, and `margin_ends = 0`. Outer edge padding (`padding = 8px`) and inter-widget spacing (`widget_spacing = 8px`) frame three horizontal lanes while extending start/end screen-edge hit targets to the corner pixels (`bar.cpp:1139`):

- **Start lane (`start`)**: `workspaces` (`1:1` `23×23px` blocks separated by `4px × 1.45 = 5.8px` base gap plus `"/"` divider padding) followed by `group:left-drawer` (`left-drawer-arrow`, `notifications`, `media`).
- **Center lane (`center`)**: `clock` centered along the full `36px` rail (`14.84px` single-line readout).
- **End lane (`end`)**: `group:right-drawer` (`right-drawer-arrow` pinned on the trailing edge with `tray`, `clipboard`, `network`, `bluetooth`, `caffeine`, `brightness` unfolding leftward via `accordion_direction = "start"`), conditional `privacy` stamp (`hide_inactive = true`), static `group:telemetry` (`padding = 10px`, `widget_spacing = 8px`), and `session` exit cap (`capsule_padding = 9px`).

Active bar capsules (`telemetry`, `privacy`, `session`) and per-widget ghost hover plates inherit `capsule_thickness = 0.78` (`round(36 × 0.78) = 28px` height), giving a uniform `4px` vertical breathing band inside the `36px` rail. Both collapsible drawers set `opacity = 0.0`, `padding = 4.0`, `widget_spacing = 8`, `accordion_duration = 200` ms (`EaseOutCubic`), and `accordion_delay_ms = 80` ms, while `network` adds a `100ms` hover peek (`peek = true`, `peek_delay_ms = 100`) and `brightness` exposes `1%` scroll-wheel dimming with `show_label = false`.

### Named Rules
**The Zero-Margin Flush Rail Rule.** `margin_edge = 0`, `margin_ends = 0`, `reserve_space = true`, and `auto_hide = false` keep the `36px` bar permanently anchored to the bottom screen edge, never floating over tiled Niri columns.

**The Quiet Periphery Accordion Rule.** Secondary utilities stay collapsed behind `16px` directional chevrons (`left-drawer-arrow`, `right-drawer-arrow`) at rest, reveal only after an `80ms` hover dwell over `200ms` (`opacity = 0.0` transparent group), and remain icon-only (`brightness.show_label = false`, `network.show_label = false`, `network.show_vpn_label = false`, `bluetooth` label off) at uniform `16px` glyph density.

## Elevation & Depth

This system uses **zero drop shadows, zero contact shadows, and zero compositor blur** (`bar.default.shadow = false`, `bar.default.contact_shadow = false`, `bar.default.compositor_blur = false`, `shell.popup_shadows = false`, `shell.panel.shadow = false`). Depth is communicated exclusively through matte opaque surface stepping (`surface` at `0.96` on the bar, OSDs, and toasts; `1.0` `solid` panels; `surface_container_low` at `0.55` alpha for empty slots; `surface_container_high` at `1.0` for occupied workspaces and the telemetry bay) bounded by crisp `1px` `outline_variant` borders.

Niri's global compositor window rules (`geometry-corner-radius 20` in `niri/window-rules.kdl`, `opacity 0.85` + `blur true` in `niri/effects.kdl`) apply independently to application windows and are untouched; `niri/layer-rules.kdl` disables xray (`xray false`) and omits blur on Noctalia layer surfaces so the `0px` rail remains crisp above any window or backdrop.

### Named Rules
**The Shadowless Tonal Step Rule.** All bar elements, attached or floating panels, popups, OSDs, and notification toasts render flat with zero drop shadows and zero backdrop blur; visual separation comes solely from opaque `surface*` contrast steps and `1px` `outline_variant` borders.

## Shapes

Form language is strictly orthogonal (`0px` corners) across every Noctalia layer surface, widget container, and media crop:
- **Bar & Capsules**: `bar.default.radius = 0`, `bar.default.capsule = false` (default widgets sit directly on the rail ground with no pill housing), `bar.default.capsule_radius = 0.0`, `capsule_group[*].radius = 0.0`, `workspaces.capsule_radius = 0.0`, `privacy.capsule_radius = 0.0`, `session.capsule_radius = 0.0`.
- **Workspace Blocks**: `workspaces.style = "regular"` with `scale = 1.45`, `pill_scale = 1.0`, `active_pill_size = 1.0`, and `inactive_pill_size = 1.0` yields `23×23px` (`round(16 × 1.45)`) `1:1` square cells for 1–2 digit workspace IDs.
- **Global Shell Chrome**: `shell.corner_radius_scale = 0.0` zeroes all `Style::radiusSm/Md/Lg/Xl` radii across buttons, inputs, cards, panels, popups, OSDs, and notification toasts; `shell.circular_avatar = false` and `media.circular_album_art = false` enforce square media and avatar crops.
- **Perimeter & Borders**: `1px` (`border_width = 1.0`) `outline_variant` borders outline the bar perimeter (`bar.cpp:3645`), `telemetry` bay, `shell.panel`, `osd`, `notification` toasts, and shell `button_borders`/`input_borders`/`popup_borders`/`card_borders = true`. Active `privacy` stamps use a `1px` `error` border; critical notifications escalate border width to `3px` `error` (`notification_toast.cpp:149`), while the solid `session` cap carries `capsule_border_width = 0.0`.

### Named Rules
**The Zero-Radius Orthogonality Rule.** `radius = 0` and `shell.corner_radius_scale = 0.0` mandate sharp `0px` corners on every Noctalia rail, bay, stamp, panel, popup, avatar, and album art frame.

## Components

### Workspaces Route Strip (Workspaces)
A sequence of `23×23px` (`round(16 × 1.45)`) `1:1` square blocks displaying numeric workspace IDs (`label_source = "id"`, `max_label_chars = 2`, `hide_when_empty = false`) separated by `"/"` hairlines (`outline_variant`, `13.56px` `700`).
- **Shape & Layout:** `0px` square cells (`capsule_radius = 0.0`, `active_pill_size = 1.0`, `inactive_pill_size = 1.0`), `5.8px` base gap expanded around centered `"/"` separators.
- **Color States:** Focused = `primary` fill / `on_primary` text; Occupied = `surface_container_high` fill / `on_surface` text; Empty = `surface_container_low` at `0.55` alpha / `on_surface` text; Urgent = `error` fill / `on_error` text; Hovered (`change_color_on_hover = true`) = `hover` fill / `on_hover` text.
- **Behavior:** Left-click switches workspace; hover displays workspace name tooltip when distinct from label (`show_tooltip = true`).

### Center Time Anchor (Clock)
A sharp, unboxed typographic time marker centered in the `36px` rail.
- **Shape & Typography:** No capsule (`bar.default.capsule = false`), `14.84px` (`font_scale = 1.06`), `700` bold weight, `tnum` tabular figures, `on_surface` ink.
- **Format & Tooltip:** Always `{:%H:%M}` on the bar; hover tooltip reveals full date `{:%A, %d %b %Y}`.

### Collapsible Hover Drawers (Left & Right Accordions)
Transparent (`opacity = 0.0`) accordion capsules keeping secondary tools invisible until pointer intent arrives.
- **Shape & Timing:** `0px` radius, `padding = 4px`, `widget_spacing = 8px`, `80ms` hover dwell (`accordion_delay_ms = 80`), `200ms` `EaseOutCubic` reveal (`accordion_duration = 200`).
- **Left Drawer (`accordion_direction = "end"`):** Resting `16px` `chevron-right` trigger (`on_surface_variant`, tooltip `"Notifications & Media"`) expands rightward to reveal `notifications` (`16px` `bell`/`bell-off` + `6px` `primary` unread dot) and `media` (`hide_when_no_media = true`, `0px` square art, `show_progress = true`, `title_scroll = "on_hover"`, `max_length = 180`).
- **Right Drawer (`accordion_direction = "start"`):** Resting `16px` `chevron-left` trigger (`on_surface_variant`, tooltip `"Tray, Clipboard, Network, Bluetooth, Caffeine, Brightness"`) anchored on the right expands leftward to reveal `tray`, `clipboard`, `network` (`show_label = false`, `peek = true`, `peek_delay_ms = 100`, `vpn_status = "both"`, `show_vpn_label = false`), `bluetooth` (icon-only), `caffeine`, and `brightness` (`show_label = false`, `1%` scroll actions).
- **Hover Feedback:** Per-member ghost overlay renders a `28px`-tall `0px`-radius `on_surface` tint at `0.10` alpha (`hover_highlight = true`).

### Privacy Alert Stamp (Privacy)
A conditional security seal that stays completely absent at rest (`hide_inactive = true`) and stamps starkly into the end lane when microphone, camera, or screen capture is active.
- **Shape & Colors:** `0px` radius, `28px` height, `6px` horizontal padding (`capsule_padding = 6`), `error_container` fill, `on_error_container` `16px` glyphs (`microphone`, `camera`, `screen-share` with `4px` spacing), and a `1px` `error` border.
- **Tooltip:** Lists active capturing application names per capture type.

### Quarantined Telemetry Bay (Volume | Battery)
A solid architectural container uniting primary system metrics (`volume`, `telemetry-sep`, `battery`) to preserve contrast across any wallpaper.
- **Shape & Colors:** `0px` radius, `28px` height, `10px` horizontal padding (`padding = 10.0`), `8px` internal spacing (`widget_spacing = 8`), `surface_container_high` fill (`opacity = 1.0`), `1px` `outline_variant` border, `on_surface` foreground.
- **Sub-controls:** `volume` (`16px` glyph + `4px` gap + `14px` `700` `%`, `mute_color = "error"`, `hide_label_when_muted = false`, left-click toggles Control Center audio tab, middle-click toggles mute, scroll ±`5%`); `telemetry-sep` (`"|"` static text, `14px` `500`, `on_surface_variant`); `battery` (`display_mode = "glyph"`, `16px` glyph + `4px` gap + `14px` `700` `%`, `warning_color = "error"` at `<= 10%` unplugged).

### Session Exit Cap (Session)
A hard-edged right-edge terminal button terminating the rail.
- **Shape & Colors:** `0px` radius, `28px` height (`34px` wide with `9px` horizontal padding around the `16px` `"shutdown"` glyph), `error` fill (`capsule_opacity = 1.0`), `on_error` glyph, `0px` border width.

### Companion Shell Chrome (Panels, OSDs, Notifications)
Attached Control Center/Session/Wallpaper panels, floating Launcher/Clipboard panels, OSD popups, and notification toasts share the rail's orthogonal `0px` vocabulary.
- **Panels:** `transparency_mode = "solid"`, `0px` radius (`corner_radius_scale = 0.0`), `1px` `outline_variant` borders, `shadow = false`, `circular_avatar = false`, `button_borders`/`input_borders`/`popup_borders`/`card_borders = true`, `popup_shadows = false`.
- **OSDs & Toasts:** `0.96` background opacity on `surface`, `0px` corners, `1px` `outline_variant` borders (escalating to `3px` `error` on critical notification urgency), with `osd.kinds.lock_keys = false`.

## Do's and Don'ts

### Do:
- **Do** keep `theme.source = "wallpaper"` and express every Noctalia surface, border, and foreground strictly through semantic Material 3 role tokens (`surface`, `surface_container_low`, `surface_container_high`, `outline_variant`, `on_surface`, `on_surface_variant`, `primary`, `error`, `error_container`, `on_error_container`).
- **Do** preserve `0px` square geometry across the entire shell (`bar.default.radius = 0`, `capsule_radius = 0.0`, `shell.corner_radius_scale = 0.0`, `circular_avatar = false`, `circular_album_art = false`).
- **Do** keep the `36px` bar flush on the bottom edge (`position = "bottom"`, `reserve_space = true`, `auto_hide = false`, `margin_edge = 0`, `margin_ends = 0`) with `1px` `outline_variant` framing and `background_opacity = 0.96`.
- **Do** maintain the binary `700`/`500` `JetBrainsMono Nerd Font Propo` weight split, `tnum` `{:%H:%M}` clock at `1.06×`, and `23×23px` `1:1` `regular` workspace squares with `"/"` dividers.
- **Do** keep secondary widgets inside flat `200ms` hover accordions (`opacity = 0.0`, `accordion_delay_ms = 80`) as uniform `16px` icon-only controls with descriptive chevron tooltips (`brightness.show_label = false`, `network.show_label = false`).
- **Do** validate every change to `modules/noctalia.nix` with `noctalia config validate` (`checkConfig = true`) while leaving `home.nix` and Niri `.kdl` files untouched.

### Don't:
- **Don't** invent or hardcode static hex palettes in `modules/noctalia.nix` or override `theme.source = "wallpaper"`.
- **Don't** add floating margins (`margin_edge > 0`, `margin_ends > 0`), rounded corners (`radius > 0`, `corner_radius_scale > 0`), pill capsules (`capsule = true` bar-wide), drop shadows (`shadow = true`, `popup_shadows = true`), or compositor blur (`compositor_blur = true`) on the bar or panels.
- **Don't** hide `volume` or `battery` percentages on mute or warning states (`hide_label_when_muted = false`), or strip the `surface_container_high` telemetry bay enclosure.
- **Don't** turn `right-drawer` utilities into verbose inline text labels (`show_label = true` on brightness/network) or remove the descriptive hover tooltips on `left-drawer-arrow` and `right-drawer-arrow`.
- **Don't** introduce intermediate font weights (`600`), 12-hour AM/PM clock formats (`{:%I:%M %p}`), or seconds counters on the resting clock.
- **Don't** modify `/home/akira/.config/nixos/home.nix` or Niri `.kdl` configs (`niri/*.kdl`) to enforce bar aesthetics; Niri's `20px` window corners and `0.85` window blur remain independent of Noctalia's `0px` chrome.
