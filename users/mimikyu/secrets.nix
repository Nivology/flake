{
  inputs,
  osConfig,
  config,
  pkgs,
  lib,
  ...
}:
{
  security.nix-secrets = {
    enable = true;
    identityPaths = [ osConfig.secrets."${config.user}/age/key".path ];
  };

  secrets =
    lib.attrsets.mapAttrs
      (
        _: secret:
        let
          user = "/hjem/" + config.user;
        in
        {
          recipients = [ config.user ];
          storage = inputs.secrets + user;
          storagePath = "/home/mimikyu/Projects/Nivology/secrets" + user;
        }
        // secret
      )
      {
        "ssh/mldsa44-ed25519".path = config.directory + "/.ssh/id_mldsa44_ed25519";
        "ssh/ed25519".path = config.directory + "/.ssh/id_ed25519";
        "spotify/client-id" = { };
        "rex/token" = { };
      };

  templates = {
    "myx-config.toml" = {
      content = (pkgs.formats.toml { }).generate "myx-config.toml" {
        client_id = config.secrets."spotify/client-id".templateKey;
        protocol = "kitty";
        bitrate = 320;
      };
      path = config.xdg.config.directory + "/myx/config.toml";
    };
  };
}
