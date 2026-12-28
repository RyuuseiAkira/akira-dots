{ ... }:

{
  programs.fastfetch = {
    enable = true;
    settings = {
      logo = {
        source = "nixos_old_small";
        padding = {
          top = 1;
          left = 1;
          right = 3;
        };
        color = {
          "1" = "#f0441c";
          "2" = "39";
        };
      };

      display = {
        separator = "  ";
        brightColor = false;
        key.width = 8;
        color = {
          keys = "blue";
          title = "#f0441c";
        };
      };

      modules = [
        {
          type = "title";
          color = {
            user = "1;38;2;240;68;28";
            at = "blue";
            host = "1;39";
          };
        }
        {
          type = "os";
          key = "os";
          format = "{name} {version-id}";
        }
        {
          type = "kernel";
          key = "kernel";
          format = "{release}";
        }
        {
          type = "wm";
          key = "wm";
          format = "{pretty-name} {version}";
        }
        {
          type = "shell";
          key = "shell";
          format = "{pretty-name} {version}";
        }
        {
          type = "uptime";
          key = "uptime";
        }
        {
          type = "memory";
          key = "mem";
          format = "{used} / {total} ({percentage})";
        }
        "break"
        {
          type = "colors";
          symbol = "circle";
          paddingLeft = 0;
        }
      ];
    };
  };
}
