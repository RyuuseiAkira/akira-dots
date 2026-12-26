{ config, lib, pkgs, ... }:

let
  efiBootFile = "BOOT${lib.toUpper pkgs.stdenv.hostPlatform.efiArch}.EFI";

  # Catppuccin Latte accent (https://github.com/catppuccin/limine)
  # mauve: 8839ef | teal: 179299 | blue: 1e66f5 | lavender: 7287fd | pink: ea76cb | peach: fe640b | green: 40a02b
  catppuccinAccent = "8839ef";

  detectWindows = pkgs.writeScript "limine-detect-windows" ''
    #!${pkgs.python3}/bin/python3
    import json
    import os
    import subprocess
    import sys
    import tempfile
    from pathlib import Path
    from typing import Optional

    LSBLK = "${pkgs.util-linux}/bin/lsblk"
    MOUNT = "${pkgs.util-linux}/bin/mount"
    UMOUNT = "${pkgs.util-linux}/bin/umount"
    EFI_MOUNT = "${config.boot.loader.efi.efiSysMountPoint}"
    ESP_PARTTYPE = "c12a7328-f81f-11d2-ba4b-00a0c93ec93b"
    WINDOWS_EFI_PARTS = ["efi", "microsoft", "boot", "bootmgfw.efi"]


    def find_case_insensitive(root: Path, parts: list[str]) -> Optional[str]:
        current = root
        matched: list[str] = []
        for target in parts:
            target_lower = target.lower()
            found_name: Optional[str] = None
            try:
                with os.scandir(current) as entries:
                    for entry in entries:
                        if entry.name.lower() == target_lower:
                            found_name = entry.name
                            break
            except OSError:
                return None
            if found_name is None:
                return None
            matched.append(found_name)
            current = current / found_name
        if not current.is_file():
            return None
        return "/" + "/".join(matched)


    def probe_device(dev: dict) -> Optional[str]:
        dev_path = dev.get("path")
        if not dev_path:
            return None

        mountpoint = dev.get("mountpoint")
        if mountpoint and Path(mountpoint).is_dir():
            return find_case_insensitive(Path(mountpoint), WINDOWS_EFI_PARTS)

        tmpdir = tempfile.mkdtemp(prefix="limine-esp-")
        mounted = False
        try:
            res = subprocess.run(
                [MOUNT, "-t", "vfat", "-o", "ro,nosuid,nodev,noexec", dev_path, tmpdir],
                check=False,
                stdout=subprocess.DEVNULL,
                stderr=subprocess.DEVNULL,
            )
            if res.returncode != 0:
                return None
            mounted = True
            return find_case_insensitive(Path(tmpdir), WINDOWS_EFI_PARTS)
        finally:
            if mounted:
                subprocess.run(
                    [UMOUNT, tmpdir],
                    check=False,
                    stdout=subprocess.DEVNULL,
                    stderr=subprocess.DEVNULL,
                )
            try:
                os.rmdir(tmpdir)
            except OSError:
                pass


    def detect_entries() -> list[tuple[str, str]]:
        res = subprocess.run(
            [LSBLK, "-Jlpo", "PATH,FSTYPE,PARTTYPE,PARTUUID,MOUNTPOINT"],
            check=True,
            capture_output=True,
            text=True,
        )
        devices = json.loads(res.stdout).get("blockdevices", [])
        found: list[tuple[str, str]] = []

        for dev in devices:
            fstype = (dev.get("fstype") or "").lower()
            parttype = (dev.get("parttype") or "").lower()
            mountpoint = dev.get("mountpoint")
            if fstype != "vfat":
                continue
            if parttype != ESP_PARTTYPE and mountpoint != EFI_MOUNT:
                continue

            relpath = probe_device(dev)
            if not relpath:
                continue

            dev_path = dev.get("path") or ""
            partuuid = dev.get("partuuid")
            if mountpoint == EFI_MOUNT:
                uri = f"boot():{relpath}"
            elif partuuid:
                uri = f"guid({partuuid}):{relpath}"
            else:
                continue
            found.append((dev_path, uri))

        return found


    def main() -> None:
        limine_conf = Path(EFI_MOUNT) / "limine" / "limine.conf"
        if not limine_conf.is_file():
            return

        detected = detect_entries()
        if not detected:
            return

        existing = limine_conf.read_text(encoding="utf-8", errors="replace")
        existing_lower = existing.lower()
        new_entries = [
            (dev_path, uri)
            for dev_path, uri in detected
            if uri.lower() not in existing_lower
            and uri.lower().replace("guid(", "uuid(", 1) not in existing_lower
        ]
        if not new_entries:
            return

        blocks: list[str] = []
        multiple = len(new_entries) > 1
        for dev_path, uri in new_entries:
            title = f"Windows ({os.path.basename(dev_path)})" if multiple else "Windows"
            blocks.append(
                f"/{title}\n"
                "    comment: Windows Boot Manager\n"
                "    protocol: efi\n"
                f"    path: {uri}"
            )

        updated = (
            existing.rstrip()
            + "\n\n# Auto-detected Windows entries\n"
            + "\n\n".join(blocks)
            + "\n"
        )
        tmp_path = limine_conf.with_name(limine_conf.name + ".tmp")
        with open(tmp_path, "w", encoding="utf-8") as fh:
            fh.write(updated)
            fh.flush()
            os.fsync(fh.fileno())
        os.replace(tmp_path, limine_conf)
        try:
            dir_fd = os.open(limine_conf.parent, os.O_RDONLY | os.O_DIRECTORY)
            try:
                os.fsync(dir_fd)
            finally:
                os.close(dir_fd)
        except OSError:
            pass

        added = ", ".join(uri for _, uri in new_entries)
        print(f"limine-detect-windows: added {added}")


    if __name__ == "__main__":
        try:
            main()
        except Exception as exc:
            print(f"limine-detect-windows: warning: {exc}", file=sys.stderr)
            sys.exit(0)
  '';
in
{
  boot.loader.timeout = lib.mkDefault 5;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.systemd-boot.enable = false;

  boot.loader.limine = {
    enable = true;
    efiSupport = true;
    maxGenerations = lib.mkDefault 15;

    style = {
      # Disable the default dark NixOS wallpaper so Catppuccin Latte's light backdrop renders cleanly.
      # To use a custom wallpaper instead, set: wallpapers = [ ./wallpaper.png ];
      wallpapers = lib.mkDefault [ ];
      backdrop = lib.mkDefault "eff1f5";

      interface = {
        branding = lib.mkDefault "NixOS";
        brandingColor = lib.mkDefault catppuccinAccent;
        helpColor = lib.mkDefault catppuccinAccent;
        helpColorBright = lib.mkDefault catppuccinAccent;
      };

      graphicalTerminal = {
        enable = lib.mkDefault true;
        palette = lib.mkDefault "eff1f5;d20f39;40a02b;df8e1d;1e66f5;ea76cb;179299;4c4f69";
        brightPalette = lib.mkDefault "6c6f85;d20f39;40a02b;df8e1d;1e66f5;ea76cb;179299;4c4f69";
        foreground = lib.mkDefault "4c4f69";
        background = lib.mkDefault "eff1f5";
        brightForeground = lib.mkDefault "4c4f69";
        brightBackground = lib.mkDefault "6c6f85";
        margin = lib.mkDefault 32;
      };
    };

    # Also install Limine to the UEFI fallback path (\EFI\BOOT\BOOTX64.EFI),
    # matching systemd-boot so firmware booting "UEFI OS" launches Limine
    # instead of a stale bootloader.
    additionalFiles = lib.mkIf (
      config.boot.loader.limine.efiSupport
      && !config.boot.loader.limine.efiInstallAsRemovable
      && !config.boot.loader.limine.enrollConfig
    ) {
      "EFI/BOOT/${efiBootFile}" = "${config.boot.loader.limine.package}/share/limine/${efiBootFile}";
    };

    # Auto-detect Windows across all EFI System Partitions after limine-install runs.
    # Disabled automatically when config hash enrollment (e.g. Secure Boot) is enabled,
    # since enrolled configs must not be modified post-install — use static extraEntries then.
    extraInstallCommands = lib.mkIf (!config.boot.loader.limine.enrollConfig) "${detectWindows}";
  };
}
