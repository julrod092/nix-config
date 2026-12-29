{
  inputs,
  pkgs,
  userConfig,
  ...
}: let
  homeDir = "/home/${userConfig.name}";
  wallpaperPath = toString userConfig.wallpaper;
in {
  imports = [
    inputs.noctalia.homeModules.default
  ];

  programs.noctalia = {
    enable = true;

    # Started by a systemd user unit ordered after niri.service.
    systemd.enable = true;

    # Helpers used by the screen_recorder plugin.
    extraPackages = [pkgs.gpu-screen-recorder pkgs.slurp];

    settings = {
      shell = {
        avatar_path = toString userConfig.avatar;
        telemetry_enabled = false;
        animation.enabled = false;
        clipboard_enabled = true;

        launcher = {
          layout = "full";
          default_view = "all";
          categories = false;
          app_grid = false;
        };

        panel = {
          transparency_mode = "solid";
          control_center_placement = "attached";
        };
      };

      audio = {
        enable_overdrive = false;
        enable_sounds = false;
        enable_volume_sounds = false;
        enable_notification_sounds = false;
      };

      brightness.enable_ddcutil = false;

      notification = {
        enable_daemon = true;
        background_opacity = 1.0;
        layer = "overlay";
      };

      osd = {
        position = "top_right";
        background_opacity = 1.0;
      };

      lockscreen = {
        enabled = true;
        blur_intensity = 0.0;
        tint_intensity = 0.0;
        transition = [];
      };

      location = {
        auto_locate = false;
        address = "El Carmen de Viboral";
      };

      weather.enabled = false;

      theme = {
        mode = "dark";
        source = "builtin";
        builtin = "Noctalia";
      };

      nightlight = {
        enabled = false;
        force = false;
        temperature_day = 6500;
        temperature_night = 4000;
      };

      wallpaper = {
        enabled = true;
        fill_mode = "crop";
        fill_color = "#000000";
        transition = [];
        transition_duration = 0;
        transition_on_startup = false;
        directory = "${homeDir}/Pictures/Wallpapers";
        default.path = wallpaperPath;
        automation.enabled = false;
      };

      # Blurred, tinted copy of the wallpaper shown in niri's overview
      # (pairs with the layer-rule in the niri configuration).
      backdrop.enabled = true;

      dock.enabled = false;

      bar.main = {
        layer = "top";
        position = "top";
        background_opacity = 0.0;
        radius = 12;
        margin_ends = 6;
        margin_edge = 6;
        padding = 8;
        widget_spacing = 6;
        shadow = false;
        capsule = true;
        capsule_opacity = 1.0;
        auto_hide = false;

        start = ["workspaces"];
        center = ["clock"];
        end = [
          "tray"
          "keyboard_layout"
          "network"
          "volume"
          "notifications"
          "battery"
          "screen_recorder"
          "control-center"
        ];
      };

      widget = {
        workspaces = {
          style = "regular";
          show_labels = true;
          label_source = "name";
          max_label_chars = 2;
          labels_only_when_occupied = true;
          hide_when_empty = true;
          pill_scale = 0.6;
          focused_color = "primary";
          occupied_color = "secondary";
          empty_color = "secondary";
        };

        clock = {
          format = "{:%H:%M %a, %b %d}";
          vertical_format = "{:%H\n%M}";
          tooltip_format = "{:%H:%M %A, %B %d}";
        };

        tray.drawer = true;

        keyboard_layout.show_glyph = true;

        notifications.hide_when_no_unread = false;

        screen_recorder = {
          type = "custom_button";
          glyph = "video";
          tooltip = "Screen Recorder";
          actions.left = "plugin noctalia/screen_recorder:service all toggle";
        };
      };

      # Screen recorder plugin, pinned through flake.lock.
      plugins = {
        enabled = ["noctalia/screen_recorder"];
        auto_update = "none";
        source = [
          {
            name = "official";
            kind = "path";
            location = "${inputs.noctalia-plugins}";
            enabled = true;
          }
        ];
      };
    };
  };
}
