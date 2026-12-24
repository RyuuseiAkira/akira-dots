{
  bar.default = {
    position = "bottom";
    reserve_space = true;
    auto_hide = false;

    thickness = 34;
    margin_edge = 8;
    margin_ends = "20%";
    concave_edge_corners = false;
    radius = 12;
    padding = 14;
    widget_spacing = 10;
    scale = 0.9;

    background_opacity = 0.80;
    compositor_blur = true;
    border_width = 0.0;
    shadow = false;
    contact_shadow = false;

    font_family = "JetBrainsMono Nerd Font Propo";
    font_weight = 600;
    font_scale = 1.0;
    color = "primary";

    capsule = false;
    hover_highlight = true;
    show_tooltip = true;

    start = [ "workspaces" ];
    center = [ "clock" ];
    end = [ "tray" "privacy" "network" "bluetooth" "volume" "battery" "session" ];
  };

  widget = {
    workspaces = {
      style = "regular";
      show_labels = false;
      hide_when_empty = false;
      capsule_radius = 10.0;
      pill_scale = 0.72;
      active_pill_size = 2.1;
      inactive_pill_size = 1.0;
      focused_color = "primary";
      occupied_color = "primary";
      empty_color = "primary";
      urgent_color = "error";
      change_color_on_hover = true;
      focused_output_only = false;
      show_tooltip = true;
    };

    clock = {
      format = "{:%I:%M}";
      tooltip_format = "{:%A, %d %B %Y}";
      font_weight = 700;
      font_scale = 1.0;
    };

    tray = {
      drawer = false;
      peek = true;
      peek_delay_ms = 100;
      glyph_position = "after";
      capsule = true;
      capsule_opacity = 0.0;
      capsule_padding = 0.0;
    };

    privacy = {
      hide_inactive = true;
    };

    network = {
      show_label = false;
      peek = false;
      peek_delay_ms = 100;
      vpn_status = "both";
      show_vpn_label = false;
    };

    bluetooth = {
      hide_when_adapter_off = false;
      show_label = true;
      peek = false;
      peek_delay_ms = 100;
    };

    volume = {
      show_glyph = true;
      show_label = true;
      hide_label_when_muted = false;
      font_weight = 700;
      actions = {
        left = "panel-toggle control-center audio";
        middle = "volume-mute";
        scroll_up = "volume-up 5%";
        scroll_down = "volume-down 5%";
      };
    };

    battery = {
      display_mode = "glyph";
      show_label = true;
      label_content = "percent";
      font_weight = 700;
    };

    session = {
      capsule = false;
    };
  };

  shell = {
    corner_radius_scale = 1.0;
    circular_avatar = true;
    button_borders = true;
    input_borders = true;
    popup_borders = false;
    popup_shadows = false;
    card_borders = false;
    font_family = "JetBrainsMono Nerd Font Propo";
    panel = {
      transparency_mode = "soft";
      borders = false;
      border_width = 0.0;
      shadow = false;
      control_center_placement = "floating";
      wallpaper_placement = "floating";
      session_placement = "floating";
      floating_offset = 8;
      open_near_click_control_center = true;
      open_near_click_session = true;
    };
  };

  osd = {
    background_opacity = 0.80;
    border = false;
    border_width = 0.0;
    kinds.lock_keys = false;
  };

  notification = {
    background_opacity = 0.80;
    border = false;
    border_width = 0.0;
  };
}
