# Colors from the website: flat paper, ink and greys, plus one accent. No other hues.
accent:
let
  variant =
    {
      paper,
      ink,
      soft,
      dot,
      raised,
      black,
      white,
    }:
    let
      # Errors and warnings use the accent, everything else stays grey.
      ansi = {
        inherit black white;
        red = accent;
        yellow = accent;
        green = ink;
        blue = soft;
        magenta = soft;
        cyan = soft;
      };
    in
    {
      primary = accent;
      on_primary = "#141414";
      secondary = ink;
      on_secondary = paper;
      tertiary = soft;
      on_tertiary = paper;
      error = accent;
      on_error = "#141414";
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
    black = "#141414";
    white = "#64686a";
  };

  dark = variant {
    paper = "#141414";
    ink = "#f3f4f4";
    soft = "#969b9d";
    dot = "#3d4142";
    raised = "#232525";
    black = "#3d4142";
    white = "#f3f4f4";
  };
}
