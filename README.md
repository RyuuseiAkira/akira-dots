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
| **Bootloader** | [Limine](https://limine-bootloader.org/) *(auto-detects Windows)* |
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
│   │   ├── bootloader.nix     # limine + windows detect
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

## Installation

This flake targets **UEFI systems (`Limine`)**. Choose the guide that matches your starting point, then follow [Host Configuration](#host-configuration) and [First Boot & Post-Install](#first-boot--post-install).

### Option A — Existing NixOS

#### 1. Clone the repository

> If `git` is not installed yet, run `nix-shell -p git` first.

```sh
git clone https://github.com/RyuuseiAkira/akira-dots.git ~/.config/nixos
cd ~/.config/nixos
```

#### 2. Create your host directory

```sh
cp -r hosts/nixos hosts/<host>
cp /etc/nixos/hardware-configuration.nix hosts/<host>/hardware-configuration.nix
```

If `/etc/nixos/hardware-configuration.nix` does not exist, generate one directly:

```sh
nixos-generate-config --show-hardware-config > hosts/<host>/hardware-configuration.nix
```

#### 3. Configure your host

Follow [Host Configuration](#host-configuration) below to edit `hosts/<host>/vars.nix` and register `<host>` in [`flake.nix`](flake.nix).

> [!IMPORTANT]
> Keep `username` matched to your existing Linux user and `stateVersion` matched to `system.stateVersion` in your current `/etc/nixos/configuration.nix`.

#### 4. Stage, build the boot entry & reboot

```sh
git add .
sudo nixos-rebuild boot --flake .#<host>
reboot
```

Using `boot` + `reboot` instead of `switch` avoids killing your current desktop session when transitioning display managers to **Noctalia Greeter** (`greetd`). `nixos-rebuild --flake` enables `nix-command` and `flakes` automatically.

---

### Option B — Fresh Install (Minimal ISO)

#### 1. Connect to the internet & enter a root shell

Ethernet connects automatically. For Wi-Fi, run `nmtui` to connect.

Then switch to a root shell (avoids `sudo` environment stripping, root-owned file edit errors, and Git dubious-ownership warnings):

```sh
sudo -i
```

#### 2. Partition, format & mount your disk (UEFI)

> [!WARNING]
> Creating a new partition table **erases all data** on `<disk>`. Check your disk name first with `lsblk` — NVMe partitions are named like `/dev/nvme0n1p1` / `p2`, while SATA/virtio disks are named like `/dev/sda1` / `2`.

Create a **GPT** partition table using `cfdisk`, `parted`, or `gdisk` with the layout below (`zramSwap` is enabled in `modules/nixos/core.nix`, so a swap partition is optional — recommended if you want hibernation or extra swap):

| Partition | Mount | Filesystem | Label | Flag / Type | Recommended Size |
| --- | --- | --- | --- | --- | --- |
| `<efi-part>` | `/mnt/boot` | `FAT32` | `BOOT` | `esp` / `EFI System` | `1 GiB` *(512 MiB min)* |
| `<swap-part>` *(optional)* | *(swap)* | `swap` | `swap` | `Linux swap` | `= RAM` *(hibernation)* or `4–8 GiB` |
| `<root-part>` | `/mnt` | `ext4` or `Btrfs` | `nixos` | Linux filesystem | Remainder of disk |

Format the EFI partition (and swap, if created):

```sh
mkfs.fat -F 32 -n BOOT /dev/<efi-part>

# Optional swap (run before nixos-generate-config so it is added to swapDevices)
mkswap -L swap /dev/<swap-part>
swapon /dev/<swap-part>
```

Then format and mount your root partition using either **ext4** or **Btrfs**:

**Option 1 — `ext4` (simplest):**

```sh
mkfs.ext4 -L nixos /dev/<root-part>

mount /dev/<root-part> /mnt
mkdir -p /mnt/boot
mount -o fmask=0077,dmask=0077 /dev/<efi-part> /mnt/boot
```

**Option 2 — `Btrfs` (subvolumes + zstd compression):**

```sh
mkfs.btrfs -L nixos /dev/<root-part>
mount /dev/<root-part> /mnt

btrfs subvolume create /mnt/root
btrfs subvolume create /mnt/home
btrfs subvolume create /mnt/nix
umount /mnt

mount -o compress=zstd,subvol=root /dev/<root-part> /mnt
mkdir -p /mnt/{home,nix,boot}
mount -o compress=zstd,subvol=home /dev/<root-part> /mnt/home
mount -o compress=zstd,noatime,subvol=nix /dev/<root-part> /mnt/nix
mount -o fmask=0077,dmask=0077 /dev/<efi-part> /mnt/boot
```

> [!TIP]
> `nixos-generate-config` keeps `subvol=` but drops `compress=zstd` and `noatime`. To keep them after reboot without editing the generated `hardware-configuration.nix`, add these lines to `hosts/<host>/default.nix`:
> ```nix
> fileSystems."/".options = [ "compress=zstd" ];
> fileSystems."/home".options = [ "compress=zstd" ];
> fileSystems."/nix".options = [ "compress=zstd" "noatime" ];
> ```

*`modules/nixos/bootloader.nix` uses **Limine** (UEFI, with automatic Windows detection across ESPs) and `modules/nixos/core.nix` automatically enables `services.btrfs.autoScrub` when a Btrfs filesystem is detected.*

#### 3. Generate hardware config & clone the flake

```sh
nixos-generate-config --root /mnt

mkdir -p /mnt/home/<user>/.config
git clone https://github.com/RyuuseiAkira/akira-dots.git /mnt/home/<user>/.config/nixos
cd /mnt/home/<user>/.config/nixos

cp -r hosts/nixos hosts/<host>
cp /mnt/etc/nixos/hardware-configuration.nix hosts/<host>/hardware-configuration.nix
```

*(Note: `<user>` must match `username` in `hosts/<host>/vars.nix`, and `<host>` should match `hostname` and `flake.nix`. `git` and `nano` are preinstalled on recent Minimal ISOs — run `nix-shell -p git` on older ISOs without `git`, or `nix-shell -p vim` if you prefer `vim`.)*

#### 4. Configure your host

Follow [Host Configuration](#host-configuration) below to edit `hosts/<host>/vars.nix` and register `<host>` in `flake.nix`.

#### 5. Stage files & install NixOS

```sh
git add .
nixos-install --flake /mnt/home/<user>/.config/nixos#<host>
```

`nixos-install --flake` enables flakes automatically and prompts you to set the **`root`** password when finished.

#### 6. Fix home ownership, set your user password & reboot

```sh
nixos-enter --root /mnt -c 'chown -R <user>:users /home/<user>'
nixos-enter --root /mnt -c 'passwd <user>'
reboot
```

- **`chown` first** ensures `/home/<user>` is owned by `<user>` (so `home-manager-<user>.service` succeeds on first boot), even if you need to retry `passwd`.
- **`passwd <user>`** is required because `nixos-install` only prompts for the `root` password — you need a user password to log in via Noctalia Greeter.

---

### Host Configuration

#### 1. Edit `hosts/<host>/vars.nix`

Reference: [`hosts/nixos/vars.nix`](hosts/nixos/vars.nix)

| Field | Description |
| --- | --- |
| `hostname` | Machine hostname (should match `<host>` in `flake.nix`) |
| `username` / `userDescription` | Linux account name and display name |
| `gitName` / `gitEmail` | Identity used by Git |
| `stateVersion` | Release version — match `/etc/nixos/configuration.nix` on an existing install; keep the current release (e.g. `"26.05"`) on a fresh install |
| `flakeDir` | Defaults automatically to `"/home/${username}/.config/nixos"` via `rec`; only change if you cloned elsewhere |
| `timeZone` | IANA time zone (e.g. `"Asia/Ho_Chi_Minh"`, `"UTC"`) |
| `locale` / `extraLocale` | System locale and regional formatting — **note:** `extraLocale` defaults to `"vi_VN"`, so change it to match `locale` if you don't want Vietnamese formatting |
| `keyboardLayout` / `keyboardVariant` | XKB layout shared by TTY/XKB, Niri, and Noctalia Greeter |
| `features` | Feature toggles: `printing` (CUPS), `fcitx5Unikey` (Vietnamese IME), `personalApps` (Discord, VSCodium, Chrome, Codex, Antigravity CLI; falls back to Firefox when `false`) |

#### 2. Register your host in [`flake.nix`](flake.nix)

Add `<host> = mkHost ./hosts/<host>;` inside `nixosConfigurations`:

```nix
nixosConfigurations = {
  nixos = mkHost ./hosts/nixos;
  <host> = mkHost ./hosts/<host>;
};
```

> [!NOTE]
> `flake.nix` uses `home-manager.backupFileExtension = "backup"`, so conflicting dotfiles during first activation are safely backed up instead of failing the switch.

---

### First Boot & Post-Install

1. **Log in** via **Noctalia Greeter** — the `niri` session is preselected.
2. **Pick a wallpaper** in Noctalia — this triggers Noctalia's templates to theme GTK, Qt, Kitty, Niri, Luciole, and more. *(GTK theming is intentionally handled by Noctalia, not Home Manager.)*
3. **Sync the login screen** *(optional)* — run `noctalia msg greeter-sync` for an immediate wallpaper and palette sync *(auto-sync is already enabled)*.
4. **Configure monitors** *(multi-display / fractional scaling)* — run `nwg-displays`. It writes `~/.config/niri/monitor.kdl`, which is automatically included by `~/.config/niri/config.kdl`.
5. **Apply future changes** — stage any new `.nix` files with `git add .` and run `switch` (alias for `nh os switch`).

> [!TIP]
> `modules/home/niri.nix` generates `~/.config/niri/config.kdl` automatically, so no manual Niri bootstrap is needed.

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
