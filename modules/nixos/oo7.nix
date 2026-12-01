{ config, lib, ... }: {
  config = lib.mkIf config.services.oo7.enable {
    services.gnome.gnome-keyring.enable = false;

    security.pam.services = {
      passwd.oo7.enable = true;
      greetd.oo7.enable = config.services.greetd.enable;
    };

    xdg.portal.config.niri."org.freedesktop.impl.portal.Secret" = lib.mkForce "oo7-portal";
  };
}
