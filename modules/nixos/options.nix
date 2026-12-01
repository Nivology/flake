{ lib, ... }: {
  options.sops.enable = lib.mkEnableOption "sops-nix integration";
}
