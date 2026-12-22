{
  inputs,
  lib,
  ...
}:
{
  imports = [
    inputs.vault.hjemModules.default
    (lib.mkAliasOptionModule [ "secrets" ] [ "security" "nix-secrets" "secrets" ])
    (lib.mkAliasOptionModule [ "templates" ] [ "security" "nix-secrets" "templates" ])
  ];
}
