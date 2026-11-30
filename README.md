# Niri and Noctalia setup on NixOS

**Current step is 5.** Back up the configuration in this repository to GitHub.

When I say **done**, mark the current step complete and show me the next one. When I ask a question, stay on the current step, explain it in plain language, and use an Arch comparison or a small example if it helps. Show me where each change goes, what each line does, and how to verify it. Update this checklist as we go.

## Checklist

- [x] **1. Test Niri inside GNOME.** Enable Niri, Alacritty, and Fuzzel, then launch `niri` from GNOME Terminal and verify that its window opens.
- [x] **2. Prepare the local Git repository.** Test the rebuild from this folder, verify Git works, and initialize the repository. The first commit is deferred to step 5.
- [x] **3. Keep Niri settings with the system config.** Set the terminal binding to Mod+Return, validate the KDL, and link the repository copy into Niri’s config path. Restart the nested window if it still uses the old binding.
- [x] **4. Add Noctalia and wallpaper-based theming.** Test the Home Manager flake, start Noctalia in Niri, and verify that changing the wallpaper changes the palette.
- [ ] **5. Back up to GitHub.** Review the tracked files and staged diff for secrets or machine details you prefer to keep private. Commit the working configuration, then push once a GitHub repository has been selected and the push is authorized. Verify the remote has the commit.

## Repository layout

```text
nixos/
├── README.md
├── configuration.nix
├── hardware-configuration.nix
├── modules/
│   ├── fcitx5.nix
│   └── noctalia.nix
└── niri/
    ├── config.kdl
    ├── keybinds.kdl
    ├── window-rules.kdl
    └── … other KDL sections
```

Keep `flake.nix`, `home.nix`, and the generated `flake.lock` in the Git backup. Keep private keys, tokens, passwords, and secret-bearing files outside the repository. Start with a private GitHub repository if you want to keep hardware identifiers and other machine details private too. Use this dedicated folder so Git only tracks files you choose for the NixOS setup.

## References

- [Niri getting started](https://niri-wm.github.io/niri/Getting-Started.html)
- [NixOS configuration and rebuilds](https://nixos.org/manual/nixos/stable/#sec-changing-config)
- [Noctalia on NixOS](https://docs.noctalia.dev/noctalia/getting-started/nixos/)

## Apply and restore the configuration

From this folder, run `sudo nixos-rebuild switch --flake "path:$PWD#nixos"` to build and activate the setup and make it the boot default. Use `test` in place of `switch` to try changes for the current boot. Keep `flake.lock` in Git so a fresh clone builds with the same input revisions.

Edit Niri's KDL files in the repository's `niri/` directory. The `config.kdl` there loads the individual sections. Run `niri validate` after editing.

On a fresh checkout at `~/.config/nixos`, create the Niri entry point before signing into Niri. If you already have a file or symlink at the destination, move it to a backup first.

```bash
mkdir -p ~/.config/niri
printf 'include "../nixos/niri/config.kdl"\n' > ~/.config/niri/config.kdl
```

The Noctalia theme settings live in `modules/noctalia.nix`. The wallpaper selection made in Noctalia is local state. On a new install, pick a wallpaper again.
