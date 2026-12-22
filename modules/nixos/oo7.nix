{ config, lib, ... }: {
  config = lib.mkIf config.services.oo7.enable {
    services.gnome.gnome-keyring.enable = false;
    xdg.portal.config.niri."org.freedesktop.impl.portal.Secret" = lib.mkForce "oo7-portal";
  };
}
