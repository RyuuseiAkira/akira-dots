{
  bar.default = {
    position = "bottom";
    reserve_space = true;
    auto_hide = false;

    thickness = 36;
    margin_edge = 0;
    margin_ends = 0;
    radius = 0;
    padding = 8;
    widget_spacing = 8;
    scale = 1.0;

    background_opacity = 0.96;
    compositor_blur = false;
    border = "outline_variant";
    border_width = 1.0;
    shadow = false;
    contact_shadow = false;

    font_family = "JetBrainsMono Nerd Font Propo";
    font_weight = 500;
    font_scale = 1.0;

    capsule = false;
    capsule_radius = 0.0;
    capsule_thickness = 0.78;
    hover_highlight = true;
    show_tooltip = true;

    start = [ "workspaces" "group:left-drawer" ];
    center = [ "clock" ];
    end = [ "group:right-drawer" "privacy" "group:telemetry" "session" ];

    capsule_group = [
      {
        id = "left-drawer";
        members = [ "left-drawer-arrow" "notifications" "media" ];
        opacity = 0.0;
        radius = 0.0;
        padding = 4.0;
        widget_spacing = 8;
        accordion = true;
        accordion_direction = "end";
        accordion_duration = 200;
        accordion_delay_ms = 80;
      }
      {
        id = "right-drawer";
        members = [ "right-drawer-arrow" "tray" "clipboard" "network" "bluetooth" "caffeine" "brightness" ];
        opacity = 0.0;
        radius = 0.0;
        padding = 4.0;
        widget_spacing = 8;
        accordion = true;
        accordion_direction = "start";
        accordion_duration = 200;
        accordion_delay_ms = 80;
      }
      {
        id = "telemetry";
        members = [ "volume" "telemetry-sep" "battery" ];
        fill = "surface_container_high";
        foreground = "on_surface";
        border = "outline_variant";
        border_width = 1.0;
        radius = 0.0;
        opacity = 1.0;
        padding = 10.0;
        widget_spacing = 8;
        accordion = false;
      }
    ];
  };

  widget = {
    workspaces = {
      style = "regular";
      show_labels = true;
      label_source = "id";
      labels_only_when_occupied = false;
      max_label_chars = 2;
      hide_when_empty = false;
      separator = "/";
      separator_color = "outline_variant";
      capsule_radius = 0.0;
      scale = 1.45;
      font_scale = 0.85;
      pill_scale = 1.0;
      active_pill_size = 1.0;
      inactive_pill_size = 1.0;
      focused_color = "primary";
      occupied_color = "surface_container_high";
      empty_color = "surface_container_low";
      urgent_color = "error";
      change_color_on_hover = true;
      focused_output_only = false;
      show_tooltip = true;
      font_weight = 700;
    };

    left-drawer-arrow = {
      type = "custom_button";
      glyph = "chevron-right";
      icon_color = "on_surface_variant";
      tooltip = "Notifications & Media";
    };

    right-drawer-arrow = {
      type = "custom_button";
      glyph = "chevron-left";
      icon_color = "on_surface_variant";
      tooltip = "Tray, Clipboard, Network, Bluetooth, Caffeine, Brightness";
    };

    clock = {
      format = "{:%H:%M}";
      tooltip_format = "{:%A, %d %b %Y}";
      font_weight = 700;
      font_scale = 1.06;
      color = "on_surface";
    };

    media = {
      circular_album_art = false;
      rotate_album_art = false;
      show_progress = true;
      title_scroll = "on_hover";
      max_length = 180;
      hide_when_no_media = true;
    };

    privacy = {
      hide_inactive = true;
      active_color = "on_error_container";
      capsule = true;
      capsule_fill = "error_container";
      capsule_foreground = "on_error_container";
      capsule_border = "error";
      capsule_border_width = 1.0;
      capsule_radius = 0.0;
      capsule_padding = 6;
    };

    volume = {
      show_glyph = true;
      show_label = true;
      hide_label_when_muted = false;
      mute_color = "error";
      font_weight = 700;
      actions = {
        left = "panel-toggle control-center audio";
        middle = "volume-mute";
        scroll_up = "volume-up 5%";
        scroll_down = "volume-down 5%";
      };
    };

    telemetry-sep = {
      type = "text";
      text = "|";
      interactive = false;
      color = "on_surface_variant";
    };

    battery = {
      display_mode = "glyph";
      show_label = true;
      label_content = "percent";
      warning_color = "error";
      font_weight = 700;
    };

    session = {
      capsule = true;
      capsule_fill = "error";
      capsule_foreground = "on_error";
      capsule_border_width = 0.0;
      capsule_radius = 0.0;
      capsule_padding = 9;
      capsule_opacity = 1.0;
    };

    brightness = {
      show_label = false;
      actions = {
        scroll_up = "brightness-up 1%";
        scroll_down = "brightness-down 1%";
      };
    };

    network = {
      show_label = false;
      peek = true;
      peek_delay_ms = 100;
      vpn_status = "both";
      show_vpn_label = false;
    };
  };

  shell = {
    corner_radius_scale = 0.0;
    circular_avatar = false;
    button_borders = true;
    input_borders = true;
    popup_borders = true;
    popup_shadows = false;
    card_borders = true;
    font_family = "JetBrainsMono Nerd Font Propo";
    panel = {
      transparency_mode = "solid";
      borders = true;
      border_color = "outline_variant";
      border_width = 1.0;
      shadow = false;
    };
  };

  osd = {
    background_opacity = 0.96;
    border = true;
    border_color = "outline_variant";
    border_width = 1.0;
    kinds.lock_keys = false;
  };

  notification = {
    background_opacity = 0.96;
    border = true;
    border_color = "outline_variant";
    border_width = 1.0;
  };
}
