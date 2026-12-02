{
  bar.default = {
    position = "top";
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

    capsule = false;
    hover_highlight = true;
    show_tooltip = true;

    start = [ "workspaces" "audio_visualizer" ];
    center = [ "clock" ];
    end = [ "tray" "privacy" "cpu" "temp" "ram" "keyboard_layout" "network" "bluetooth" "volume" "battery" "session" ];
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
      occupied_color = "on_surface_variant";
      empty_color = "surface_container_highest";
      urgent_color = "error";
      change_color_on_hover = true;
      focused_output_only = false;
      show_tooltip = true;
    };

    audio_visualizer = {
      width = 84;
      bands = 12;
      centered = true;
      show_wave = false;
      show_when_idle = true;
    };

    clock = {
      format = "{:%H:%M}";
      tooltip_format = "{:%A, %d %B %Y}";
      font_weight = 700;
      font_scale = 1.12;
    };

    privacy = {
      hide_inactive = true;
    };

    cpu = {
      visualization = "none";
      show_glyph = true;
      show_value = true;
      peek = true;
      peek_delay_ms = 100;
    };

    temp = {
      visualization = "none";
      show_glyph = true;
      show_value = true;
      peek = true;
      peek_delay_ms = 100;
    };

    ram = {
      stat = "ram_pct";
      visualization = "none";
      show_glyph = true;
      show_value = true;
      peek = true;
      peek_delay_ms = 100;
    };

    keyboard_layout = {
      hide_when_single_layout = true;
      show_glyph = false;
      show_label = true;
      display = "short";
      font_weight = 700;
    };

    network = {
      show_label = true;
      peek = true;
      peek_delay_ms = 100;
      vpn_status = "both";
      show_vpn_label = false;
    };

    bluetooth = {
      hide_when_adapter_off = false;
      show_label = true;
      peek = true;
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
