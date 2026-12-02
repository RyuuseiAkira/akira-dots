{
  bar.default = {
    position = "bottom";
    reserve_space = true;
    auto_hide = false;

    thickness = 32;
    margin_edge = 0;
    margin_ends = "18%";
    concave_edge_corners = true;
    radius_top_left = 16;
    radius_top_right = 16;
    radius_bottom_left = 16;
    radius_bottom_right = 16;
    padding = 16;
    widget_spacing = 10;
    scale = 0.92;

    background_opacity = 0.44;
    compositor_blur = true;
    border_width = 0.0;
    shadow = false;
    contact_shadow = false;

    font_family = "JetBrainsMono Nerd Font Propo";
    font_weight = 500;
    font_scale = 1.0;

    capsule = false;
    capsule_thickness = 0.76;
    hover_highlight = true;
    show_tooltip = true;

    start = [ "workspaces" "group:left-drawer" ];
    center = [ "clock" ];
    end = [ "group:right-drawer" "privacy" "volume" "battery" "session" ];

    capsule_group = [
      {
        id = "left-drawer";
        members = [ "left-drawer-arrow" "notifications" "media" ];
        opacity = 0.0;
        radius = 11.0;
        padding = 4.0;
        widget_spacing = 9;
        accordion = true;
        accordion_direction = "end";
        accordion_duration = 200;
        accordion_delay_ms = 80;
      }
      {
        id = "right-drawer";
        members = [ "right-drawer-arrow" "tray" "clipboard" "network" "bluetooth" "caffeine" "brightness" ];
        opacity = 0.0;
        radius = 11.0;
        padding = 4.0;
        widget_spacing = 9;
        accordion = true;
        accordion_direction = "start";
        accordion_duration = 200;
        accordion_delay_ms = 80;
      }
    ];
  };

  widget = {
    workspaces = {
      style = "focus_hint";
      show_labels = true;
      show_icons = false;
      label_source = "id";
      max_label_chars = 2;
      hide_when_empty = false;
      change_color_on_hover = true;
      focused_output_only = false;
      show_tooltip = true;
      font_weight = 600;
    };

    left-drawer-arrow = {
      type = "custom_button";
      glyph = "chevron-right";
      tooltip = "Notifications & Media";
    };

    right-drawer-arrow = {
      type = "custom_button";
      glyph = "chevron-left";
      tooltip = "Tray, Clipboard, Network, Bluetooth, Caffeine, Brightness";
    };

    clock = {
      format = "{:%H:%M}";
      tooltip_format = "{:%A, %d %b %Y}";
      font_weight = 600;
      font_scale = 1.02;
    };

    media = {
      circular_album_art = true;
      rotate_album_art = false;
      show_progress = true;
      title_scroll = "on_hover";
      max_length = 160;
      hide_when_no_media = true;
    };

    privacy = {
      hide_inactive = true;
    };

    volume = {
      show_glyph = true;
      show_label = true;
      hide_label_when_muted = false;
      font_weight = 500;
      actions = {
        left = "panel-toggle control-center audio";
        middle = "volume-mute";
        scroll_up = "volume-up 5%";
        scroll_down = "volume-down 5%";
      };
    };

    battery = {
      display_mode = "graphic";
      show_label = false;
    };

    session = {
      capsule = false;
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
    corner_radius_scale = 1.0;
    circular_avatar = true;
    button_borders = true;
    input_borders = true;
    popup_borders = false;
    popup_shadows = false;
    card_borders = true;
    font_family = "JetBrainsMono Nerd Font Propo";
    panel = {
      transparency_mode = "glass";
      borders = false;
      border_width = 0.0;
      shadow = false;
    };
  };

  osd = {
    background_opacity = 0.72;
    border = false;
    border_width = 0.0;
    kinds.lock_keys = false;
  };

  notification = {
    background_opacity = 0.78;
    border = false;
    border_width = 0.0;
  };
}
