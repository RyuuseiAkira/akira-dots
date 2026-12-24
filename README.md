# NixOS + Niri + Noctalia Configuration

A standalone, modular **NixOS + Home Manager** flake built around **Niri** and the **Noctalia** ecosystem — no GNOME or GDM dependency.

## Stack

| Component | Tool |
| --- | --- |
| Compositor | [Niri](https://github.com/YaLTeR/niri) (with `xwayland-satellite` and `xdg-desktop-portal-gnome`/`gtk`) |
| Shell / Bar / Polkit / Lock / Idle / Clipboard | [Noctalia](https://github.com/noctalia-dev/noctalia) |
| Display Manager / Login Screen | [Noctalia Greeter](https://github.com/noctalia-dev/noctalia-greeter) (`greetd`) |
| File Manager | [Luciole](https://github.com/noctalia-dev/luciole) |
| Terminal & Shell | Kitty + Zsh (Oh My Zsh + Spaceship) |
| Audio / Power / Drives | PipeWire, UPower, Power Profiles Daemon, UDisks2 + `udiskie` |
| Input Method (optional) | Fcitx5 + Unikey (Vietnamese) |
| Rebuild Helper | `nh` (with automatic garbage collection) |

## Repository Layout

```text
nixos/
├── flake.nix                      # Flake inputs & mkHost helper
├── flake.lock                     # Pinned input revisions (commit this)
├── hosts/
│   └── nixos/                     # Machine-specific config (forkers copy this folder)
│       ├── default.nix            # Imports hardware-configuration.nix & modules/nixos
│       ├── vars.nix               # All personal/machine variables & feature toggles
│       └── hardware-configuration.nix
├── modules/
│   ├── nixos/                     # Reusable system-level modules
│   │   ├── default.nix
│   │   ├── core.nix               # Boot, network, bluetooth, audio, locale, nh, zram
│   │   ├── fonts.nix              # Noto, Emoji, CJK fallback fonts
│   │   ├── niri.nix               # Niri, Noctalia Greeter, PAM keyring unlock
│   │   └── users.nix              # Normal user account
│   └── home/                      # Reusable Home Manager modules
│       ├── default.nix            # Imports desktop, niri, noctalia & apps
│       ├── desktop.nix            # Cursor, udiskie, mimeApps, Qt, dconf
│       ├── niri.nix               # Manages ~/.config/niri/config.kdl automatically
│       ├── noctalia.nix           # Noctalia settings (polkit, idle, greeter auto-sync)
│       ├── noctalia-bars/
│       │   └── akirabar.nix       # Bar & panel preset
│       └── apps/                  # App & program modules
│           ├── default.nix        # Imports core/programs + applies feature toggles
│           ├── core.nix           # Core WM companion apps (imv, mpv, zathura, ...)
│           ├── personal.nix       # Opinionated/personal apps (optional)
│           ├── fcitx5.nix         # Vietnamese IME (optional)
│           ├── kitty.nix          # Kitty terminal
│           ├── luciole.nix        # Luciole file manager
│           └── zsh.nix            # Zsh, plugins, aliases
└── niri/                          # Live-reloaded Niri KDL configuration
    ├── config.kdl
    ├── keybinds.kdl
    ├── session.kdl
    ├── layout.kdl
    ├── input.kdl
    ├── window-rules.kdl
    ├── layer-rules.kdl
    ├── animations.kdl
    ├── effects.kdl
    └── outputs.kdl
```

## Quick Start (Using or Forking This Config)

1. **Clone the repository:**

   ```sh
   git clone <your-repo-url> ~/.config/nixos
   cd ~/.config/nixos
   ```

2. **Create a host directory for your machine:**

   ```sh
   cp -r hosts/nixos hosts/myhost
   cp /etc/nixos/hardware-configuration.nix hosts/myhost/hardware-configuration.nix
   ```

3. **Edit `hosts/myhost/vars.nix`:**

   Change your `hostname`, `username`, `userDescription`, `flakeDir`, `timeZone`, `locale`, `extraLocale`, `keyboardLayout`, and feature toggles (`printing`, `fcitx5Unikey`, `personalApps`).

   > Keep `stateVersion` matching the NixOS release you originally installed on that machine.

4. **Register your host in `flake.nix`:**

   ```nix
   nixosConfigurations = {
     myhost = mkHost ./hosts/myhost;
   };
   ```

5. **Stage new files and build/switch:**

   Nix flakes only see Git-tracked files unless you pass `path:`.

   ```sh
   git add .
   sudo nixos-rebuild switch --flake .#myhost
   ```

   *(If you do not want to stage files yet, use `sudo nixos-rebuild switch --flake "path:$PWD#myhost"`.)*

6. **Reboot** into **Noctalia Greeter**. No manual `~/.config/niri/config.kdl` setup is needed — `modules/home/niri.nix` generates it automatically on switch.

7. **Optional first sync:** Once logged into Niri, pick a wallpaper in Noctalia and run `noctalia msg greeter-sync` once so the login screen immediately matches your theme and wallpaper (future changes auto-sync).

## What Is Safe to Change

### Safe to customize freely
- **`hosts/<host>/vars.nix`** — identity, timezone, locale, keyboard, cursor/icon names, and feature toggles (`features.printing`, `features.fcitx5Unikey`, `features.personalApps`).
- **`modules/home/apps/personal.nix`** — add/remove personal apps, or disable the whole file with `features.personalApps = false` (default browser automatically falls back to Firefox).
- **`modules/home/apps/core.nix`** — swap companion apps (image/video/PDF viewers, audio mixer, system monitor).
- **`modules/home/apps/fcitx5.nix`** — toggle off completely via `features.fcitx5Unikey = false` if you do not need Vietnamese input.
- **`modules/home/noctalia-bars/akirabar.nix`** — bar layout, widgets, opacity, margins, font, and panel placement.
- **`modules/home/noctalia.nix`** — idle timeouts, theme templates, and Noctalia plugins.
- **`modules/home/apps/kitty.nix`**, **`modules/home/apps/luciole.nix`**, & **`modules/home/apps/zsh.nix`** — terminal, file manager, shell theme, and aliases.
- **`niri/*.kdl`** — keybinds, gaps, rounded corners, animations, window rules, touchpad/mouse settings. Edits live-reload; verify with `niri validate`.

### Be careful when changing
- **`hosts/<host>/hardware-configuration.nix`** — machine-specific disk UUIDs, filesystems, and kernel modules. Always generate/copy this from your own machine.
- **`stateVersion`** in `hosts/<host>/vars.nix` — do not bump casually on an existing install; it controls compatibility defaults for system and app data.
- **`modules/nixos/niri.nix`** — do not enable another display manager (GDM, SDDM, LightDM) alongside `noctalia-greeter` / `greetd`.
- **`modules/home/desktop.nix`** — **do not** add a Home Manager `gtk = { ... }` block or set `dconf` `color-scheme` here; Noctalia manages GTK CSS and dark/light mode directly, and HM files would conflict or override it.
- **`modules/home/niri.nix`** — `monitor.kdl` (`nwg-displays`) and `noctalia.kdl` (Noctalia palette) are intentionally kept as writable `optional=true` includes so tools can update them without rebuilds.

### Keep out of public Git repos
- Passwords, SSH/GPG private keys, API tokens, and `.impeccable/` scratch files (ignored via `.gitignore`).
- If you want to hide hardware UUIDs from `hardware-configuration.nix`, keep your fork private.

## Daily Commands

| Command | Description |
| --- | --- |
| `switch` | Runs `nh os switch` (builds, activates, sets boot default) |
| `test` | Runs `nh os test` (activates for current boot only) |
| `update` | Runs `nix flake update` on `flakeDir` |
| `niri validate` | Checks Niri KDL syntax and config validity |
| `noctalia msg greeter-sync` | Manually pushes wallpaper & palette to Noctalia Greeter |

> **Note:** `nh os switch` uses Git's flake view, so run `git add .` after creating new `.nix` files.

## Keybindings (Niri)

| Keys | Action |
| --- | --- |
| `Mod+T` | Open terminal (`kitty`) |
| `Mod+A` | Toggle app launcher |
| `Mod+S` | Toggle control center |
| `Mod+V` | Toggle clipboard history |
| `Mod+L` | Lock screen |
| `Mod+BackSpace` | Toggle power menu (lock, logout, suspend, reboot, shutdown) |
| `Mod+Tab` | Toggle workspace overview |
| `Mod+Q` | Close focused window |
| `Mod+W` / `Mod+Shift+W` | Toggle floating / switch focus floating ↔ tiling |
| `Mod+F` / `Mod+M` / `Mod+Shift+F` | Maximize column / maximize to edges / fullscreen |
| `Mod+Shift+S` / `Print` / `Alt+Print` | Screenshot region / screen / window |
| `Mod+Shift+A` | Annotate screenshot |
| `Mod+Shift+C` | Color picker |
| `Mod+Shift+N` | Toggle night light |
| `XF86Audio*` / `XF86MonBrightness*` | Volume, mic mute, media, brightness (Noctalia OSD) |

See [niri/keybinds.kdl](niri/keybinds.kdl) for the full list.
