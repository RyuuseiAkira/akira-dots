# Colors from the website: flat paper and ink, one orange accent.
let
  accent = "#f0441c";

  variant =
    {
      paper,
      ink,
      soft,
      dot,
      raised,
      error,
      ansi,
    }:
    {
      primary = accent;
      on_primary = "#141414";
      secondary = ink;
      on_secondary = paper;
      tertiary = soft;
      on_tertiary = paper;
      inherit error;
      on_error = paper;
      surface = paper;
      on_surface = ink;
      surface_container = raised;
      on_surface_variant = soft;
      outline_variant = dot;
      hover = raised;
      on_hover = ink;
      terminal = {
        background = paper;
        foreground = ink;
        cursor = accent;
        cursor_text = "#141414";
        selection_bg = ink;
        selection_fg = paper;
        normal = ansi;
        bright = ansi // {
          black = soft;
        };
      };
    };
in
{
  version = 2;

  light = variant {
    paper = "#f3f4f4";
    ink = "#141414";
    soft = "#64686a";
    dot = "#c3c8c9";
    raised = "#e6e9e9";
    error = "#b00030";
    ansi = {
      black = "#141414";
      red = "#b00030";
      green = "#3f6b2e";
      yellow = "#855b00";
      blue = "#2f5f93";
      magenta = "#7d4283";
      cyan = "#256b72";
      white = "#64686a";
    };
  };

  dark = variant {
    paper = "#141414";
    ink = "#f3f4f4";
    soft = "#969b9d";
    dot = "#3d4142";
    raised = "#232525";
    error = "#f2385a";
    ansi = {
      black = "#3d4142";
      red = "#ff5c7a";
      green = "#8fbf7a";
      yellow = "#e0b050";
      blue = "#7fb0e0";
      magenta = "#c79acb";
      cyan = "#78c0c6";
      white = "#f3f4f4";
    };
  };
}
