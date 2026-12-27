{ pkgs, hostVars, ... }:

{
  # Noctalia Greeter display manager (greetd-based)
  services.displayManager.noctalia-greeter = {
    enable = true;
    passwordless-sync-users = [ hostVars.username ];
    settings = {
      session.default = "niri";
      user.default = hostVars.username;
      appearance = {
        scheme = "Synced";
        theme_mode = "dark";
        hide_logo = true;
      };
      cursor = {
        theme = hostVars.cursorTheme;
        size = hostVars.cursorSize;
        path = pkgs.bibata-cursors;
      };
      keyboard = {
        layout = hostVars.keyboardLayout;
        numlock = true;
      };
      idle.timeout = 300;
    };
  };

  security.pam.services.greetd.enableGnomeKeyring = true;

  programs.niri = {
    enable = true;
    useNautilus = false;
  };

  # Native Wayland for Electron/Chromium apps (crisp fractional scaling)
  environment.sessionVariables.NIXOS_OZONE_WL = "1";
}
