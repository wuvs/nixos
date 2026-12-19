{
  host,
  inputs,
  lib,
  pkgs,
  ...
}: let
  resolution = lib.splitString "x" (builtins.head (lib.splitString "@" host.mode));
  width = lib.toInt (builtins.elemAt resolution 0);
  height = lib.toInt (builtins.elemAt resolution 1);

  mkClock = output: format: cy: {
    box_height = 0.0;
    box_width = 0.0;
    cx = width / 2.0;
    inherit cy output;
    placement_height = height * 1.0;
    placement_width = width * 1.0;
    rotation = 0.0;
    type = "clock";

    settings = {
      background = false;
      font_family = "Inter Variable";
      inherit format;
    };
  };

  mkLockscreenWidgets = output: {
    "lockscreen-login-box@${output}" = {
      box_height = 196.0;
      box_width = 810.0;
      cx = width / 2.0;
      cy = height * 898.0 / 1080.0;
      inherit output;
      placement_height = height * 1.0;
      placement_width = width * 1.0;
      rotation = 0.0;
      type = "login_box";

      settings = {
        background_color = "surface_container";
        background_opacity = 0.88;
        background_radius = 12.0;
        center_password_text = false;
        input_opacity = 1.0;
        input_radius = 6.0;
        layout = "regular";
        show_caps_lock = true;
        show_keyboard_layout = true;
        show_login_button = true;
        show_media = true;
        show_session_buttons = true;
        show_unlock_hint = true;
        show_weather = true;
      };
    };
    "lockscreen-clock-time@${output}" = mkClock output "{:%H:%M}" (height / 2.0);
    "lockscreen-clock-date@${output}" = mkClock output "{:%d %B %Y}" (height * 1133.5 / 2160.0);
  };

  lockscreenWidgets = lib.mergeAttrsList (map mkLockscreenWidgets host.lockscreenOutputs);
in {
  imports = [inputs.noctalia.homeModules.default];
  home.packages = with pkgs; [
    brightnessctl
  ];

  programs.noctalia = {
    enable = true;
    systemd.enable = true;

    settings = {
      brightness.sync_all_monitors = true;
      bar.default.margin_ends = 300;
      control_center.calendar.show_events_card = false;

      desktop_widgets.enabled = false;

      idle = {
        behavior_order = ["lock" "screen-off" "lock-and-suspend"];
        behavior = {
          lock = {
            action = "lock";
            enabled = true;
            timeout = 600.0;
          };
          "lock-and-suspend" = {
            action = "lock_and_suspend";
            enabled = true;
            timeout = 900.0;
          };
          "screen-off" = {
            action = "screen_off";
            enabled = false;
            timeout = 660.0;
          };
        };
      };

      location.auto_locate = true;

      lockscreen.transition = [];

      lockscreen_widgets = {
        enabled = true;
        schema_version = 2;
        widget_order = builtins.attrNames lockscreenWidgets;

        grid = {
          cell_size = 16;
          major_interval = 4;
          visible = true;
        };

        widget = lockscreenWidgets;
      };

      nightlight = {
        enabled = true;
      };

      audio.colorize_icons = true;
      dock.colorize_icons = true;
      notification.colorize_icons = true;

      shell = {
        lang = "en";
        greeter_sync.auto_sync = true;
        launch_apps_as_systemd_services = true;
        polkit_agent = true;
        polkit_colorize_icons = true;
        screen_time_colorize_icons = true;
        launcher.colorize_icons = true;
        window_switcher.colorize_icons = true;
      };

      theme = {
        builtin = "Noctalia";
        mode = "dark";
        source = "wallpaper";
        wallpaper_scheme = "vibrant";

        templates = {
          builtin_ids = ["btop" "gtk3" "gtk4" "kitty" "qt" "luciole" "umbriel"];
          community_ids = ["claude-code" "brave-origin" "fastfetch" "pywalfox" "zed" "tmux" "fzf" "discord" "bat" "yazi" "spicetify" "opencode" "prismlauncher" "zen-browser"];
        };
      };

      wallpaper = {
        directory = "~/Pictures/Wallpapers";
        default.path = "~/Pictures/Wallpapers/8.jpg";
        last.path = "~/Pictures/Wallpapers/8.jpg";
      };
    };
  };

  home.file."Pictures/Wallpapers" = {
    source = ./wallpapers;
    recursive = true;
  };
}
