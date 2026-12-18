{
  self',
  config,
  lib,
  treeOf,
  ...
}:
{
  users.users.mimikyu = { name, ... }: {
    isNormalUser = true;
    shell = self'.packages.nushell;
    description = "Felipe Duarte";
    extraGroups = [ "wheel" ];

    initialPassword = lib.mkIf (!config.security.nix-secrets.enable) "nixos";
    hashedPasswordFile =
      lib.mkIf config.security.nix-secrets.enable
        config.secrets."${name}/password".path;

    openssh.authorizedKeys.keys = [
      "ecdsa-sha2-nistp256 AAAAE2VjZHNhLXNoYTItbmlzdHAyNTYAAAAIbmlzdHAyNTYAAABBBJRyJ3RdkVQsdZpnQ0+hPPwzI+lg9XprrK3ntSFPldhBsA4sywtAy4U2P+9DtdeON29opxsUyiDd2yprr2iwWG8= termius@s20fe"
    ];
  };

  hjem.users.mimikyu = {
    imports = treeOf "users/mimikyu";
    clobberFiles = true;
  };

  users.mutableUsers = false;
  users.users.root.initialPassword = "!";
}
