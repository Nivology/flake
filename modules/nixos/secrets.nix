{
  inputs,
  config,
  pkgs,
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
        "restic/password" = { };
        "rclone/password" = { };
        "access-tokens/github" = { };
      };

  templates = {
    "nix-tokens.conf" = {
      content =
        (pkgs.formats.nixConf {
          inherit (config.nix) package;
          inherit (config.nix.package.out) version;
        }).generate
          "nix-tokens.conf"
          {
            extra-access-tokens = "github.com=${config.secrets."access-tokens/github".templateKey}";
          };
      group = "wheel";
      mode = "0440";
    };

    "restic-rclone.ini".content = lib.mkIf config.preservation.enable (
      lib.generators.toINI { } {
        mega = {
          type = "mega";
          user = "felipesdrs@hotmail.com";
          pass = config.secrets."rclone/password".templateKey;
        };
      }
    );
  };
}
