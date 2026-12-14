{ config, lib, ... }: {
  # Revisit this module after #544377 hits nixos-unstable:
  # https://github.com/NixOS/nixpkgs/pull/544377
  config = lib.mkIf config.services.oo7.enable {
    services.gnome.gnome-keyring.enable = false;

    security.pam.services = {
      passwd.oo7.enable = true;
      greetd.oo7.enable = config.services.greetd.enable;
    };

    xdg.portal.config.niri."org.freedesktop.impl.portal.Secret" = lib.mkForce "oo7-portal";
  };
}
