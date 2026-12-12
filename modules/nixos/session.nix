{pkgs, ...}: {
  programs.hyprland = {
    enable = true;
    xwayland.enable = true;
    withUWSM = true;
  };

  services.displayManager.noctalia-greeter = {
    enable = true;
    settings = {
      session = {
        default = "Hyprland (uwsm-managed)";
      };
      appearance = {
        hide_logo = true;
      };
      clock = {
        enabled = true;
        position = "above-panel";
        time_format = "{:%H:%M}";
        date_format = "%A, %x";
      };
    };
  };
  systemd.user.settings.Manager.DefaultLimitNOFILE = 524288;

  services.gvfs.enable = true;

  services.gnome.gnome-keyring.enable = true;
  security.pam.services.greetd.enableGnomeKeyring = true;

  xdg.portal = {
    enable = true;
    extraPortals = [
      pkgs.gnome-keyring
      pkgs.xdg-desktop-portal-gnome
    ];
    config.common = {
      "org.freedesktop.impl.portal.Secret" = ["gnome-keyring"];
      "org.freedesktop.impl.portal.Background" = ["gnome"];
    };
  };
}
