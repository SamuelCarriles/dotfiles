{ inputs, ... }: {
  flake.modules.nixos.desktop = { pkgs, ... }: {
    imports = [ inputs.umbriel.nixosModules.default ];

    services = {
      # Enable the X11 windowing system.
      # You can disable this if you're only using the Wayland session.
      xserver.enable = false;
      displayManager.ly.enable = true;
      udisks2.enable = true;
      gvfs.enable = true;
      tumbler.enable = true;

    };

    programs = {
      thunar = {
        enable = true;
        plugins = [ pkgs.thunar-volman ];
      };

      niri.enable = true;
      umbriel.enable = true;

      dconf = {
        enable = true;
        profiles.user.databases = [
          {
            settings = {
              "org/gnome/desktop/interface" = {
                icon-theme = "Papirus";
              };
            };
          }
        ];
      };
    };

    environment = {
      sessionVariables = {
        NIXOS_OZONE_WL = "1";
        # Esto es para el plugin de noctalia que maneja los cursores
        GSETTINGS_SCHEMA_DIR = "${pkgs.gsettings-desktop-schemas}/share/gsettings-schemas/${pkgs.gsettings-desktop-schemas.name}/glib-2.0/schemas";
      };

      systemPackages = with pkgs; [
        alacritty
        xwayland-satellite
        waybar
        noctalia
        phinger-cursors
        adw-gtk3
        papirus-icon-theme
        glib

        # Para cursores
        # Para cambiar de cursores con plugin de noctalia
        (python3.withPackages (
          ps: with ps; [
            win2xcur
            wand
          ]
        ))
        imagemagick
        zenity
        phinger-cursors
        bibata-cursors
        volantes-cursors
        vimix-cursors
        capitaine-cursors
        layan-cursors

        # Para previews
        ffmpegthumbnailer
      ];
    };
  };
}
