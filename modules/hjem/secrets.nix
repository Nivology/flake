{
  inputs,
  lib,
  ...
}:
{
  imports = [
    inputs.secrets.hjemModules.default
    (lib.mkAliasOptionModule [ "secrets" ] [ "security" "nix-secrets" "secrets" ])
    (lib.mkAliasOptionModule [ "templates" ] [ "security" "nix-secrets" "templates" ])
  ];
}
