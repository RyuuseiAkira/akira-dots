<div align="center">

# akira-dots

Modular **NixOS + Home Manager** flake for **Niri** and the **Noctalia** ecosystem.

![NixOS](https://img.shields.io/badge/NixOS-unstable-5277C3?style=flat-square&logo=nixos&logoColor=white)
![Compositor](https://img.shields.io/badge/WM-Niri-84d6c2?style=flat-square)
![Shell](https://img.shields.io/badge/Shell-Noctalia-84d6c2?style=flat-square)
![Home Manager](https://img.shields.io/badge/Home%20Manager-flake-5277C3?style=flat-square)

[Previews](#previews) · [Stack](#stack) · [Layout](#layout) · [Installation](#installation) · [Commands](#commands) · [Keybindings](#keybindings)

</div>

---

## Previews

![Desktop](assets/desktop.png)

| Launcher | Noctalia Greeter |
| :---: | :---: |
| ![Launcher](assets/launcher.png) | ![Greeter](assets/greeter.png) |

## Stack

| Role | Package |
| --- | --- |
| **Compositor** | [Niri](https://github.com/YaLTeR/niri) + `xwayland-satellite` |
| **Desktop Shell** | [Noctalia](https://github.com/noctalia-dev/noctalia) *(bar, launcher, polkit, lock, idle, clipboard, OSD)* |
| **Display Manager** | [Noctalia Greeter](https://github.com/noctalia-dev/noctalia-greeter) (`greetd`) |
| **Bootloader** | [Limine](https://limine-bootloader.org/) *(Catppuccin Latte, auto-detects Windows)* |
| **File Manager** | [Luciole](https://github.com/noctalia-dev/luciole) |
| **Terminal & Shell** | Kitty + Zsh *(Starship, Atuin, fzf-tab, zoxide)* |
| **Audio & Hardware** | PipeWire, UPower, Power Profiles Daemon, UDisks2 + `udiskie` |
| **Input Method** | Fcitx5 + Unikey *(optional)* |
| **CLI Helper** | `nh` *(with weekly GC)* |

## Layout

```text
akira-dots/
├── flake.nix                  # inputs & mkHost
├── flake.lock                 # pinned revisions
├── INSTALL.md                 # full setup & ISO guide
├── assets/                    # readme screenshots
├── hosts/nixos/
│   ├── default.nix            # host entry
│   └── vars.nix               # identity, locale & toggles
├── modules/
│   ├── nixos/                 # system modules
│   │   ├── bootloader.nix     # limine + windows detect
│   │   ├── core.nix           # base, audio, network, nh, zram
│   │   ├── fonts.nix          # noto, emoji, cjk, be vietnam pro
│   │   ├── niri.nix           # niri, greeter, keyring
│   │   └── users.nix          # user account
│   └── home/                  # home-manager modules
│       ├── desktop.nix        # cursor, udiskie, mime, qt
│       ├── niri.nix           # ~/.config/niri/config.kdl
│       ├── noctalia/
│       │   ├── default.nix    # polkit, idle, greeter sync
│       │   ├── bars/
│       │   │   └── akirabar.nix # bar preset
│       │   ├── palettes/
│       │   │   └── akira.nix  # custom colors, accent follows the wallpaper
│       │   └── plugins/
│       │       └── dots/      # wi-fi, bluetooth & battery in dots
│       ├── wallpapers/        # dot face, light & dark
│       └── apps/
│           ├── core.nix       # imv, mpv, zathura, cli tools
│           ├── personal.nix   # optional user apps
│           ├── fcitx5.nix     # optional vietnamese IME
│           ├── git.nix        # git, delta, direnv
│           ├── kitty.nix      # terminal
│           ├── luciole.nix    # file manager
│           └── zsh.nix        # starship, plugins & aliases
└── niri/                      # live-reloaded KDL configs
```

## Installation

Targets **UEFI systems (`Limine`)**. See the full step-by-step guide in **[`INSTALL.md`](INSTALL.md)**:

- **[Existing NixOS](INSTALL.md#option-a--existing-nixos)** — clone, copy `hosts/nixos`, configure your host, and reboot into Noctalia Greeter
- **[Fresh Install (Minimal ISO)](INSTALL.md#option-b--fresh-install-minimal-iso)** — UEFI partitioning (`ext4` or `Btrfs` + optional swap), `nixos-install --flake`, and user setup
- **[Host Configuration](INSTALL.md#host-configuration)** — `vars.nix` fields and registering `<host>` in [`flake.nix`](flake.nix)
- **[First Boot & Post-Install](INSTALL.md#first-boot--post-install)** — Noctalia theming, greeter sync, and multi-monitor setup

### Quick Start (Existing NixOS)

```sh
git clone https://github.com/RyuuseiAkira/akira-dots.git ~/.config/nixos
cd ~/.config/nixos
cp -r hosts/nixos hosts/<host>
cp /etc/nixos/hardware-configuration.nix hosts/<host>/hardware-configuration.nix
# Edit hosts/<host>/vars.nix and register <host> in flake.nix
git add .
# Git ignores the hardware config; let Nix see it without committing it
git add -fN hosts/<host>/hardware-configuration.nix
git update-index --assume-unchanged hosts/<host>/hardware-configuration.nix
sudo nixos-rebuild boot --flake .#<host>
reboot
```

## Commands

| Command | Action |
| --- | --- |
| `switch` | `nh os switch` *(build, activate, set boot default)* |
| `test` | `nh os test` *(activate for current boot only)* |
| `update` | `nix flake update` on `flakeDir` |
| `gc` | `nh clean all` *(garbage-collect old generations)* |
| `niri validate` | Validate Niri KDL syntax |
| `noctalia msg greeter-sync` | Push wallpaper & palette to Noctalia Greeter |

> [!TIP]
> Stage new `.nix` files with `git add .` before running `switch` / `nh os switch`.

## Keybindings

| Keys | Action |
| --- | --- |
| `Mod+T` | Terminal (`kitty`) |
| `Mod+A` | App launcher |
| `Mod+S` | Control center |
| `Mod+V` | Clipboard history |
| `Mod+L` | Lock screen |
| `Mod+BackSpace` | Power menu |
| `Mod+Tab` | Workspace overview |
| `Mod+Q` | Close window |
| `Mod+W` / `Mod+Shift+W` | Toggle floating / swap focus |
| `Mod+F` / `Mod+M` / `Mod+Shift+F` | Maximize column / edges / fullscreen |
| `Mod+Shift+S` / `Print` / `Alt+Print` | Screenshot region / screen / window |
| `Mod+Shift+A` | Annotate screenshot |
| `Mod+Shift+C` | Color picker |
| `Mod+Shift+N` | Toggle night light |
| `XF86Audio*` / `XF86MonBrightness*` | Volume, mic, media & brightness *(Noctalia OSD)* |

Full list in [`niri/keybinds.kdl`](niri/keybinds.kdl).
