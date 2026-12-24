rec {
  # Machine & user identity
  hostname = "nixos";
  username = "akira";
  userDescription = "akira";
  stateVersion = "26.05";

  # Where this flake repo lives on disk (used by nh, shell aliases, and Niri live include)
  flakeDir = "/home/${username}/.config/nixos";

  # Regional settings
  timeZone = "Asia/Ho_Chi_Minh";
  locale = "en_US.UTF-8";
  extraLocale = "vi_VN";
  keyboardLayout = "us";
  keyboardVariant = "";

  # Theme & appearance (shared between greeter and desktop)
  cursorTheme = "Bibata-Modern-Classic";
  cursorSize = 24;
  iconTheme = "Papirus-Dark";

  # Optional feature toggles
  features = {
    printing = true;       # CUPS printing support
    fcitx5Unikey = true;   # Vietnamese input method (Fcitx5 + Unikey)
    personalApps = true;   # Discord, VSCodium, Chrome, Codex, Antigravity CLI
  };
}
