{ config, lib, hostVars, ... }:

{
  # Bootloader
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Networking & hardware
  networking.hostName = hostVars.hostname;
  networking.networkmanager.enable = true;
  hardware.bluetooth = {
    enable = true;
    settings.General.Experimental = true;
  };
  hardware.graphics.enable = true;
  services.power-profiles-daemon.enable = true;
  services.upower.enable = true;
  services.udisks2.enable = true;
  services.gvfs.enable = true;
  services.libinput.enable = true;
  services.btrfs.autoScrub.enable =
    lib.mkDefault (lib.any (fs: fs.fsType == "btrfs") (lib.attrValues config.fileSystems));
  services.fstrim.enable = true;
  services.fwupd.enable = true;
  zramSwap.enable = true;

  # Locale & time
  time.timeZone = hostVars.timeZone;
  i18n.defaultLocale = hostVars.locale;
  i18n.extraLocaleSettings = {
    LC_ADDRESS = hostVars.extraLocale;
    LC_IDENTIFICATION = hostVars.extraLocale;
    LC_MEASUREMENT = hostVars.extraLocale;
    LC_MONETARY = hostVars.extraLocale;
    LC_NAME = hostVars.extraLocale;
    LC_NUMERIC = hostVars.extraLocale;
    LC_PAPER = hostVars.extraLocale;
    LC_TELEPHONE = hostVars.extraLocale;
    LC_TIME = hostVars.locale;
  };

  # Keyboard
  services.xserver.xkb = {
    layout = hostVars.keyboardLayout;
    variant = hostVars.keyboardVariant;
  };

  # Printing (controlled via hosts/<host>/vars.nix)
  services.printing.enable = hostVars.features.printing;

  # Audio with PipeWire
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  # Base programs
  programs.git.enable = true;
  programs.zsh.enable = true;
  programs.firefox.enable = true;

  # nh CLI helper & automatic garbage collection
  programs.nh = {
    enable = true;
    flake = hostVars.flakeDir;
    clean = {
      enable = true;
      extraArgs = "--keep-since 4d --keep 3";
    };
  };

  # Nix settings
  nixpkgs.config.allowUnfree = true;
  nix.settings = {
    auto-optimise-store = true;
    experimental-features = [
      "nix-command"
      "flakes"
    ];
  };

  system.stateVersion = hostVars.stateVersion;
}
