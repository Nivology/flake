{ self', pkgs, ... }: {
  packages = builtins.attrValues {
    inherit (self'.packages) nvim zen-browser;
    inherit (pkgs) myx zathura;
  };
}
