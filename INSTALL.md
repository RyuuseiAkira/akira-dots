# Installation Guide

← Back to [README](README.md)

[Option A — Existing NixOS](#option-a--existing-nixos) · [Option B — Fresh Install (Minimal ISO)](#option-b--fresh-install-minimal-iso) · [Host Configuration](#host-configuration) · [First Boot & Post-Install](#first-boot--post-install)

This flake targets **UEFI systems (`Limine`)**. Choose the guide that matches your starting point, then follow [Host Configuration](#host-configuration) and [First Boot & Post-Install](#first-boot--post-install).

---

## Option A — Existing NixOS

### 1. Clone the repository

> If `git` is not installed yet, run `nix-shell -p git` first.

```sh
git clone https://github.com/RyuuseiAkira/akira-dots.git ~/.config/nixos
cd ~/.config/nixos
```

### 2. Create your host directory

```sh
cp -r hosts/nixos hosts/<host>
cp /etc/nixos/hardware-configuration.nix hosts/<host>/hardware-configuration.nix
```

If `/etc/nixos/hardware-configuration.nix` does not exist, generate one directly:

```sh
nixos-generate-config --show-hardware-config > hosts/<host>/hardware-configuration.nix
```

### 3. Configure your host

Follow [Host Configuration](#host-configuration) below to edit `hosts/<host>/vars.nix` and register `<host>` in [`flake.nix`](flake.nix).

> [!IMPORTANT]
> Keep `username` matched to your existing Linux user and `stateVersion` matched to `system.stateVersion` in your current `/etc/nixos/configuration.nix`.

### 4. Stage, build the boot entry & reboot

```sh
git add .
git add -fN hosts/<host>/hardware-configuration.nix
git update-index --assume-unchanged hosts/<host>/hardware-configuration.nix
sudo nixos-rebuild boot --flake .#<host>
reboot
```

Git ignores `hardware-configuration.nix` because it only fits one machine, but flakes only see files Git knows about. The two extra commands let Nix see it without committing it. Run them once per clone.

Using `boot` + `reboot` instead of `switch` avoids killing your current desktop session when transitioning display managers to **Noctalia Greeter** (`greetd`). `nixos-rebuild --flake` enables `nix-command` and `flakes` automatically.

---

## Option B — Fresh Install (Minimal ISO)

### 1. Connect to the internet & enter a root shell

Ethernet connects automatically. For Wi-Fi, run `nmtui` to connect.

Then switch to a root shell (avoids `sudo` environment stripping, root-owned file edit errors, and Git dubious-ownership warnings):

```sh
sudo -i
```

### 2. Partition, format & mount your disk (UEFI)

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

### 3. Generate hardware config & clone the flake

```sh
nixos-generate-config --root /mnt

mkdir -p /mnt/home/<user>/.config
git clone https://github.com/RyuuseiAkira/akira-dots.git /mnt/home/<user>/.config/nixos
cd /mnt/home/<user>/.config/nixos

cp -r hosts/nixos hosts/<host>
cp /mnt/etc/nixos/hardware-configuration.nix hosts/<host>/hardware-configuration.nix
```

*(Note: `<user>` must match `username` in `hosts/<host>/vars.nix`, and `<host>` should match `hostname` and `flake.nix`. `git` and `nano` are preinstalled on recent Minimal ISOs — run `nix-shell -p git` on older ISOs without `git`, or `nix-shell -p vim` if you prefer `vim`.)*

### 4. Configure your host

Follow [Host Configuration](#host-configuration) below to edit `hosts/<host>/vars.nix` and register `<host>` in `flake.nix`.

### 5. Stage files & install NixOS

```sh
git add .
git add -fN hosts/<host>/hardware-configuration.nix
git update-index --assume-unchanged hosts/<host>/hardware-configuration.nix
nixos-install --flake /mnt/home/<user>/.config/nixos#<host>
```

Git ignores `hardware-configuration.nix`; the two extra commands let Nix see it without committing it. Run them once per clone.

`nixos-install --flake` enables flakes automatically and prompts you to set the **`root`** password when finished.

### 6. Fix home ownership, set your user password & reboot

```sh
nixos-enter --root /mnt -c 'chown -R <user>:users /home/<user>'
nixos-enter --root /mnt -c 'passwd <user>'
reboot
```

- **`chown` first** ensures `/home/<user>` is owned by `<user>` (so `home-manager-<user>.service` succeeds on first boot), even if you need to retry `passwd`.
- **`passwd <user>`** is required because `nixos-install` only prompts for the `root` password — you need a user password to log in via Noctalia Greeter.

---

## Host Configuration

### 1. Edit `hosts/<host>/vars.nix`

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

### 2. Register your host in [`flake.nix`](flake.nix)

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

## First Boot & Post-Install

1. **Log in** via **Noctalia Greeter** — the `niri` session is preselected. Noctalia opens a setup wizard on first login; leave its palette menu alone to keep the `Akira` colors.
2. **Pick light or dark** with `noctalia msg theme-mode-toggle` — the face wallpaper follows, and Noctalia's templates theme GTK, Qt, Kitty, fzf, Niri, Luciole, and more. *(GTK theming is intentionally handled by Noctalia, not Home Manager.)*
   Pick any other wallpaper and the accent color follows it; the rest of the palette stays the same. The face and pictures without color use the default orange.
3. **Sync the login screen** *(optional)* — run `noctalia msg greeter-sync` for an immediate wallpaper and palette sync *(auto-sync is already enabled)*.
4. **Configure monitors** *(multi-display / fractional scaling)* — run `nwg-displays`. It writes `~/.config/niri/monitor.kdl`, which is automatically included by `~/.config/niri/config.kdl`. The lock screen layout in `modules/home/noctalia/bars/akirabar.nix` is set for `eDP-1` at 1920x1080, scale 2; change the output name and sizes there if your display differs (`niri msg outputs` lists them).
5. **Apply future changes** — stage any new `.nix` files with `git add .` and run `switch` (alias for `nh os switch`).

> [!TIP]
> `modules/home/niri.nix` generates `~/.config/niri/config.kdl` automatically, so no manual Niri bootstrap is needed.
