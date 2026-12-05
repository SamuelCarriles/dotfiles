# Noctalia settings, mirrored from the GUI by the dmopp/settings-to-nix plugin
# (/home/sack/.local/state/noctalia/settings.toml). Every export overwrites this file.
#
# This file is your backup: keep it somewhere safe, for example in git.
#
# To restore, run this as your user in the directory of this file:
#   $(nix-build --no-out-link ./gui-settings.nix)/bin/noctalia-restore-settings
# It replaces settings.toml (the old one is kept as settings.toml.bak-<time>).
# Then restart Noctalia; it installs the plugins listed here again on startup.
{ pkgs ? import <nixpkgs> { } }:
let
  settings = {
    audio.enable_overdrive = true;
    bar.default = {
      background_opacity = 0.4999999888241291;
      color = "primary";
      font_family = "JetBrainsMono NF SemiBold";
      icon_color = "secondary";
      start = [ "wallpaper" "bar" "workspaces" ];
    };
    calendar = {
      account.personal_google = {
        color = "primary";
        name = "Personal Calendar";
        type = "google";
      };
      enabled = true;
    };
    config_version = 14;
    control_center.shortcuts = [
      {
        type = "wifi";
      }
      {
        type = "bluetooth";
      }
      {
        type = "nightlight";
      }
      {
        type = "power_profile";
      }
      {
        type = "dark_mode";
      }
      {
        type = "caffeine";
      }
    ];
    desktop_widgets = {
      grid = {
        cell_size = 16;
        major_interval = 4;
        visible = true;
      };
      schema_version = 2;
      widget = { };
      widget_order = [ ];
    };
    location.auto_locate = true;
    lockscreen_widgets = {
      enabled = true;
      grid = {
        cell_size = 16;
        major_interval = 4;
        visible = true;
      };
      schema_version = 2;
      widget = {
        "lockscreen-login-box@HDMI-A-1" = {
          box_height = 196.0;
          box_width = 810.0;
          cx = 960.0;
          cy = 898.0;
          output = "HDMI-A-1";
          placement_height = 1080.0;
          placement_width = 1920.0;
          rotation = 0.0;
          settings = {
            background_color = "surface_variant";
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
          type = "login_box";
        };
        "lockscreen-login-box@eDP-1" = {
          box_height = 196.0;
          box_width = 810.0;
          cx = 960.0;
          cy = 898.0;
          output = "eDP-1";
          placement_height = 1080.0;
          placement_width = 1920.0;
          rotation = 0.0;
          settings = {
            background_color = "surface_variant";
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
          type = "login_box";
        };
        "lockscreen-login-box@winit" = {
          box_height = 196.0;
          box_width = 810.0;
          cx = 476.0;
          cy = 854.0;
          output = "winit";
          placement_height = 1036.0;
          placement_width = 952.0;
          rotation = 0.0;
          settings = {
            background_color = "surface_variant";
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
          type = "login_box";
        };
      };
      widget_order = [
        "lockscreen-login-box@winit"
        "lockscreen-login-box@HDMI-A-1"
        "lockscreen-login-box@eDP-1"
      ];
    };
    nightlight.enabled = true;
    plugins.enabled = [
      "raycursive/niri-displays"
      "vn1k/cursor"
      "dmopp/settings-to-nix"
      "mindnbytes/nix-status"
    ];
    shell = {
      app_icon_color = "on_hover";
      font_family = "Noto Sans CJK JP";
      niri_overview_type_to_launch_enabled = true;
      panel.transparency_mode = "soft";
      password_style = "random";
    };
    theme = {
      builtin = "Catppuccin";
      community_palette = "Solarized";
      mode = "dark";
      source = "wallpaper";
      templates = {
        builtin_ids = [ "alacritty" "gtk3" "niri" ];
        community_ids = [ "chromium-based" "thunar" "yazi" ];
      };
      wallpaper_scheme = "m3-content";
    };
    wallpaper = {
      automation.recursive = true;
      directory_dark = "/home/sack/Pictures/Wallpapers/Dark";
      directory_light = "/home/sack/Pictures/Wallpapers/Light";
    };
    widget.bar.type = "raycursive/niri-displays:bar";
  };
  settingsToml = (pkgs.formats.toml { }).generate "noctalia-settings.toml" settings;
in
(pkgs.writeShellScriptBin "noctalia-restore-settings" ''
  set -eu
  PATH=${pkgs.coreutils}/bin:$PATH
  if [ -n "''${NOCTALIA_STATE_HOME:-}" ]; then
    dir="$NOCTALIA_STATE_HOME/noctalia"
  elif [ -n "''${XDG_STATE_HOME:-}" ]; then
    dir="$XDG_STATE_HOME/noctalia"
  else
    dir="$HOME/.local/state/noctalia"
  fi
  mkdir -p "$dir"
  if [ -e "$dir/settings.toml" ]; then
    backup="$dir/settings.toml.bak-$(date +%Y%m%d-%H%M%S)"
    cp "$dir/settings.toml" "$backup"
    echo "Previous settings saved to $backup"
  fi
  tmp=$(mktemp "$dir/.settings.toml.XXXXXX")
  cat ${settingsToml} > "$tmp"
  chmod 644 "$tmp"
  mv "$tmp" "$dir/settings.toml"
  # Skip the first-run wizard; it would write its own choices over the restored ones.
  touch "$dir/.setup-complete"
  echo "Noctalia settings restored to $dir/settings.toml."
  echo "Restart Noctalia so it installs the plugins from the restored settings."
'') // { inherit settings; }
