<div align="center">

# akira-dots

Modular **NixOS + Home Manager** flake for **Niri** and the **Noctalia** ecosystem.

![NixOS](https://img.shields.io/badge/NixOS-unstable-5277C3?style=flat-square&logo=nixos&logoColor=white)
![Compositor](https://img.shields.io/badge/WM-Niri-84d6c2?style=flat-square)
![Shell](https://img.shields.io/badge/Shell-Noctalia-84d6c2?style=flat-square)
![Home Manager](https://img.shields.io/badge/Home%20Manager-flake-5277C3?style=flat-square)

[Previews](#previews) · [Stack](#stack) · [Layout](#layout) · [Quick Start](#quick-start) · [Commands](#commands) · [Keybindings](#keybindings)

</div>

---

## Previews

<!-- Drop screenshots into assets/ to populate these previews -->
![Desktop](assets/desktop.png)

| Launcher & Overview | Noctalia Greeter |
| :---: | :---: |
| ![Launcher](assets/launcher.png) | ![Greeter](assets/greeter.png) |

## Stack

| Role | Package |
| --- | --- |
| **Compositor** | [Niri](https://github.com/YaLTeR/niri) + `xwayland-satellite` |
| **Desktop Shell** | [Noctalia](https://github.com/noctalia-dev/noctalia) *(bar, launcher, polkit, lock, idle, clipboard, OSD)* |
| **Display Manager** | [Noctalia Greeter](https://github.com/noctalia-dev/noctalia-greeter) (`greetd`) |
| **File Manager** | [Luciole](https://github.com/noctalia-dev/luciole) |
| **Terminal & Shell** | Kitty + Zsh *(Oh My Zsh + Spaceship)* |
| **Audio & Hardware** | PipeWire, UPower, Power Profiles Daemon, UDisks2 + `udiskie` |
| **Input Method** | Fcitx5 + Unikey *(optional)* |
| **CLI Helper** | `nh` *(with weekly GC)* |

## Layout

```text
akira-dots/
├── flake.nix                  # inputs & mkHost
├── flake.lock                 # pinned revisions
├── hosts/nixos/
│   ├── default.nix            # host entry
│   ├── vars.nix               # identity, locale & toggles
│   └── hardware-configuration.nix
├── modules/
│   ├── nixos/                 # system modules
│   │   ├── core.nix           # base, audio, network, nh, zram
│   │   ├── fonts.nix          # noto, emoji, cjk
│   │   ├── niri.nix           # niri, greeter, keyring
│   │   └── users.nix          # user account
│   └── home/                  # home-manager modules
│       ├── desktop.nix        # cursor, udiskie, mime, qt
│       ├── niri.nix           # ~/.config/niri/config.kdl
│       ├── noctalia.nix       # polkit, idle, greeter sync
│       ├── noctalia-bars/
│       │   └── akirabar.nix   # bar preset
│       └── apps/
│           ├── core.nix       # imv, mpv, zathura, cli tools
│           ├── personal.nix   # optional user apps
│           ├── fcitx5.nix     # optional vietnamese IME
│           ├── git.nix        # git, delta, direnv
│           ├── kitty.nix      # terminal
│           ├── luciole.nix    # file manager
│           └── zsh.nix        # shell & aliases
└── niri/                      # live-reloaded KDL configs
```

## Quick Start

### Existing NixOS Install

1. **Clone the repo**
   ```sh
   git clone https://github.com/RyuuseiAkira/akira-dots.git ~/.config/nixos
   cd ~/.config/nixos
   ```

2. **Create your host directory**
   ```sh
   cp -r hosts/nixos hosts/myhost
   cp /etc/nixos/hardware-configuration.nix hosts/myhost/hardware-configuration.nix
   ```

3. **Configure [`hosts/myhost/vars.nix`](hosts/nixos/vars.nix)**
   Update `hostname`, `username`, `gitName`, `gitEmail`, `flakeDir`, `timeZone`, `locale`, `keyboardLayout`, and feature toggles (`printing`, `fcitx5Unikey`, `personalApps`).

4. **Register your host in [`flake.nix`](flake.nix)**
   ```nix
   nixosConfigurations = {
     myhost = mkHost ./hosts/myhost;
   };
   ```

5. **Build, switch & reboot**
   ```sh
   git add .
   sudo nixos-rebuild switch --flake .#myhost
   ```
   Reboot into **Noctalia Greeter**. Once logged in, pick a wallpaper and optionally run `noctalia msg greeter-sync` for an immediate login-screen theme sync.

### Fresh Install (Minimal ISO)

> Assumes a **UEFI** system (`systemd-boot` in `modules/nixos/core.nix`), active internet, and your root and EFI partitions already formatted and mounted at `/mnt` and `/mnt/boot`.

1. **Generate hardware config**
   ```sh
   sudo nixos-generate-config --root /mnt
   ```

2. **Clone directly into the target user's `flakeDir`**
   ```sh
   sudo mkdir -p /mnt/home/<user>/.config
   sudo nix-shell -p git --run 'git clone https://github.com/RyuuseiAkira/akira-dots.git /mnt/home/<user>/.config/nixos'
   ```

3. **Create your host config**
   ```sh
   cd /mnt/home/<user>/.config/nixos
   sudo cp -r hosts/nixos hosts/<myhost>
   sudo cp /mnt/etc/nixos/hardware-configuration.nix hosts/<myhost>/hardware-configuration.nix
   ```
   Edit `hosts/<myhost>/vars.nix` (`hostname`, `username`, `gitName`, `gitEmail`, `flakeDir`, `timeZone`, `locale`, `keyboardLayout`, `features`) and add `<myhost> = mkHost ./hosts/<myhost>;` to `flake.nix`.

4. **Stage files and install**
   ```sh
   sudo nix-shell -p git --run 'git add .'
   sudo NIX_CONFIG="experimental-features = nix-command flakes" nixos-install --flake /mnt/home/<user>/.config/nixos#<myhost>
   ```

5. **Set your user password, fix ownership & reboot**
   `nixos-install` only prompts for the `root` password, so set your user password before rebooting:
   ```sh
   sudo nixos-enter --root /mnt -c 'passwd <user> && chown -R <user>:users /home/<user>'
   reboot
   ```
   After logging in via **Noctalia Greeter**, pick a wallpaper and optionally run `noctalia msg greeter-sync` for an immediate login-screen theme sync.

> [!NOTE]
> - Keep `stateVersion` in `vars.nix` matched to the NixOS release you originally installed.
> - `modules/home/niri.nix` generates `~/.config/niri/config.kdl` automatically — no manual Niri bootstrap needed.
> - GTK theming is handled by Noctalia's templates, not Home Manager's `gtk` module.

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
