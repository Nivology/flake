{
  inputs,
  config,
  lib,
  ...
}:
{
  security.nix-secrets = {
    enable = true;
    identityPaths = [ "/var/lib/nix-secrets/identities.txt" ];
  };

  secrets =
    lib.mapAttrs
      (
        _: secret:
        let
          host = "/nixos/" + config.networking.hostName;
        in
        {
          recipients = [ config.networking.hostName ];
          storage = inputs.secrets + host;
          storagePath = "/home/mimikyu/Projects/Nivology/secrets" + host;
        }
        // secret
      )
      {
        "mimikyu/password".neededForUsers = true;
        "mimikyu/age/key".owner = "mimikyu";
        "ssh/mldsa44-ed25519" = { };
      };
}
