{
  inputs,
  lib,
  ...
}:
{
  imports = [
    inputs.secrets.nixosModules.default
    (lib.mkAliasOptionModule [ "secrets" ] [ "security" "nix-secrets" "secrets" ])
    (lib.mkAliasOptionModule [ "templates" ] [ "security" "nix-secrets" "templates" ])
  ];

  secrets =
    lib.mapAttrs
      (
        _: secret:
        {
          recipients = [ "hosts" ];
        }
        // secret
      )
      {
      };
}
