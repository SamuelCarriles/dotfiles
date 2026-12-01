{
  flake.modules.nixos.desktop = { pkgs, ... }: {
    services = {
      # Enable the X11 windowing system.
      # You can disable this if you're only using the Wayland session.
      xserver.enable = false;
      displayManager.ly.enable = true;
      udisks2.enable = true;
      gvfs.enable = true;

    };

    programs = {
      thunar = {
        enable = true;
        plugins = [ pkgs.thunar-volman ];
      };
      niri.enable = true;
      dconf = {
        enable = true;
        profiles.user.databases = [
          {
            settings = {
              "org/gnome/desktop/interface" = {
                icon-theme = "Papirus-Dark";
              };
            };
          }
        ];
      };
    };

    environment = {
      sessionVariables = {
        NIXOS_OZONE_WL = "1";
        XDG_DATA_DIRS = [
          "${pkgs.gsettings-desktop-schemas}/share/gsettings-schemas/${pkgs.gsettings-desktop-schemas.name}"
        ];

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
        gsettings-desktop-schemas

        # Para cambiar de cursores con plugin de noctalia
        (python3.withPackages (
          ps: with ps; [
            win2xcur
            wand
          ]
        ))
        imagemagick
        zenity
      ];
    };
  };
}
