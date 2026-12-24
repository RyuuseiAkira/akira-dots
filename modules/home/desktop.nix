{ pkgs, hostVars, ... }:

let
  browser =
    if hostVars.features.personalApps then "google-chrome.desktop" else "firefox.desktop";
in
{
  home.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    xwayland-satellite
    brightnessctl
    wl-clipboard
    ffmpegthumbnailer
    poppler-utils
    _7zz
    unzip
    p7zip
    adw-gtk3
    papirus-icon-theme
    gtk3
    gtk4
    kdePackages.kcolorscheme
    qt6Packages.qt6ct
  ];

  services.udiskie = {
    enable = true;
    tray = "auto";
  };

  # Pointer cursor (GTK theming itself is managed by Noctalia)
  home.pointerCursor = {
    enable = true;
    name = hostVars.cursorTheme;
    package = pkgs.bibata-cursors;
    size = hostVars.cursorSize;
    x11.enable = true;
  };

  fonts.fontconfig.enable = true;

  # Do not set color-scheme here so Noctalia's dark/light toggle persists
  dconf.settings."org/gnome/desktop/interface" = {
    gtk-theme = "adw-gtk3-dark";
    icon-theme = hostVars.iconTheme;
    cursor-theme = hostVars.cursorTheme;
  };

  xdg.configFile."mimeapps.list".force = true;
  xdg.dataFile."applications/mimeapps.list".force = true;
  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "inode/directory" = "dev.noctalia.luciole.desktop";
      "text/html" = browser;
      "x-scheme-handler/http" = browser;
      "x-scheme-handler/https" = browser;
      "x-scheme-handler/about" = browser;
      "x-scheme-handler/unknown" = browser;
      "application/pdf" = "org.pwmt.zathura.desktop";
      "image/png" = "imv.desktop";
      "image/jpeg" = "imv.desktop";
      "image/webp" = "imv.desktop";
      "image/gif" = "imv.desktop";
      "image/svg+xml" = "imv.desktop";
      "video/mp4" = "mpv.desktop";
      "video/x-matroska" = "mpv.desktop";
      "video/webm" = "mpv.desktop";
      "audio/mpeg" = "mpv.desktop";
      "audio/flac" = "mpv.desktop";
    };
  };

  qt = {
    enable = true;
    platformTheme = {
      name = "qt6ct";
      package = pkgs.qt6Packages.qt6ct;
    };
  };

  programs.luciole = {
    enable = true;
    settings = {
      browser = {
        view_mode = "grid";
        show_hidden = false;
      };
    };
  };
}
