{
  self,
  config,
  lib,
  ...
}:
let
  inherit (config.modules) users;
in
{
  services.userborn.enable = true;

  users.mutableUsers = false;
  users.users =
    (builtins.mapAttrs (username: user: {
      isNormalUser = true;
      inherit (user) shell description extraGroups;

      initialPassword = lib.mkIf (!config.sops.enable) "nixos";
      hashedPasswordFile = lib.mkIf config.sops.enable config.sops.secrets."${username}/password".path;

      openssh = { inherit (user) authorizedKeys; };
    }) users)
    // {
      root.initialPassword = "!";
    };

  hjem.users = builtins.mapAttrs (username: _: {
    imports = [ (self.outPath + "/users/${username}.nix") ];
  }) users;

  hjem = {
    extraModules = [ self.hjemModules.default ];
    clobberByDefault = true;
  };
}
