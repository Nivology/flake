{ self', pkgs, ... }:
{
  security.nix-secrets.enable = true;

  packages = builtins.attrValues {
    inherit (self'.packages) nvim zen-browser;
    inherit (pkgs) legcord myx zathura;
  };
}
