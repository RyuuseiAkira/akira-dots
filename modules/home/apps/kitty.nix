{ config, ... }:

{
  programs.kitty = {
    enable = true;
    extraConfig = ''
      globinclude ${config.xdg.configHome}/kitty/themes/noctalia.conf
    '';
    settings = {
      cursor_shape = "beam";
      cursor_trail = 1;
      confirm_os_window_close = 0;
      window_padding_width = 5;
    };
  };
}
