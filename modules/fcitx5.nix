{ pkgs, ... }:

let
  ini = pkgs.formats.ini { };
in
{
  i18n.inputMethod = {
    enable = true;
    type = "fcitx5";
    fcitx5 = {
      addons = [ pkgs.qt6Packages.fcitx5-unikey ];
      waylandFrontend = true;
      systemd.enable = true;
    };
  };

  xdg.configFile."fcitx5/config".source = ini.generate "fcitx5-config" {
    "Hotkey/TriggerKeys"."0" = "Super+space";
    Behavior = {
      ActiveByDefault = "False";
      ShareInputState = "All";
    };
  };

  xdg.configFile."fcitx5/profile".source = ini.generate "fcitx5-profile" {
    "Groups/0" = {
      Name = "Default";
      "Default Layout" = "us";
      # Use when Fcitx5 is active (default off - en)
      DefaultIM = "unikey";
    };
    "Groups/0/Items/0".Name = "keyboard-us";
    "Groups/0/Items/1".Name = "unikey";
    GroupOrder."0" = "Default";
  };

  xdg.configFile."fcitx5/conf/unikey.conf".source =
    (pkgs.formats.iniWithGlobalSection { }).generate "fcitx5-unikey-config" {
      globalSection.InputMethod = "Simple Telex";
    };
}
