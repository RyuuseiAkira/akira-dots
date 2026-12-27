let
  font = "Be Vietnam Pro";
in
{
  bar.default = {
    position = "bottom";
    reserve_space = true;
    auto_hide = false;

    thickness = 34;
    margin_edge = 8;
    margin_ends = "14%";
    concave_edge_corners = false;
    radius = 0;
    padding = 14;
    widget_spacing = 22;
    scale = 1.0;

    background_opacity = 1.0;
    compositor_blur = false;
    border_width = 0.0;
    shadow = false;
    contact_shadow = false;

    font_family = font;
    font_weight = 400;
    font_scale = 1.0;
    color = "on_surface";

    capsule = false;
    capsule_radius = 0; # also squares the hover highlight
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
      separator = " ";
      capsule_radius = 80.0;
      pill_scale = 0.62;
      active_pill_size = 1.0;
      inactive_pill_size = 1.0;
      focused_color = "primary";
      occupied_color = "on_surface";
      empty_color = "outline_variant";
      urgent_color = "error";
      change_color_on_hover = true;
      focused_output_only = false;
      show_tooltip = true;
    };

    clock = {
      format = "{:%I:%M}";
      tooltip_format = "{:%A, %d %B %Y}";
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

    # Drawn in dots by ../noctalia-plugins/dots
    network.type = "akira/dots:network";
    bluetooth.type = "akira/dots:bluetooth";
    battery.type = "akira/dots:battery";

    volume = {
      show_glyph = true;
      show_label = true;
      hide_label_when_muted = false;
      custom_image = "${../noctalia-plugins/dots/volume.svg}";
      custom_image_colorize = true;
      mute_color = "on_surface_variant";
      actions = {
        left = "panel-toggle control-center audio";
        middle = "volume-mute";
        scroll_up = "volume-up 5%";
        scroll_down = "volume-down 5%";
      };
    };

    session = {
      capsule = false;
      custom_image = "${../noctalia-plugins/dots/power.svg}";
      custom_image_colorize = true;
    };
  };

  shell = {
    corner_radius_scale = 0.0;
    circular_avatar = true;
    button_borders = true;
    input_borders = true;
    popup_borders = true;
    popup_shadows = false;
    card_borders = false;
    font_family = font;
    panel = {
      transparency_mode = "solid";
      borders = true;
      border_width = 1.0;
      shadow = false;
      control_center_placement = "floating";
      wallpaper_placement = "floating";
      session_placement = "floating";
      floating_offset = 8;
      open_near_click_control_center = true;
      open_near_click_session = true;
    };
  };

  lockscreen = {
    blur_intensity = 0.0;
    tint_intensity = 0.0;
  };

  # Sits below the face on the wallpaper. Sizes are for 1920x1080 at scale 2.
  lockscreen_widgets = {
    widget_order = [ "lockscreen-login-box@eDP-1" ];
    widget."lockscreen-login-box@eDP-1" = {
      type = "login_box";
      output = "eDP-1";
      placement_width = 960.0;
      placement_height = 540.0;
      box_width = 810.0;
      box_height = 196.0;
      cx = 480.0;
      cy = 428.0;
      settings = {
        background_opacity = 1.0;
        background_radius = 0.0;
        input_radius = 0.0;
        show_unlock_hint = false; # would cover the face
      };
    };
  };

  osd = {
    background_opacity = 1.0;
    border = true;
    border_width = 1.0;
    kinds.lock_keys = false;
  };

  notification = {
    background_opacity = 1.0;
    border = true;
    border_width = 1.0;
  };
}
