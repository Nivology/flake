{
  config,
  pkgs,
  lib,
  ...
}:
{
  imports = [
    (lib.mkAliasOptionModule [ "secrets" ] [ "security" "nix-secrets" "secrets" ])
    (lib.mkAliasOptionModule [ "templates" ] [ "security" "nix-secrets" "templates" ])
  ];

  secrets = {
    "restic/password".recipients = [ "ghost" ];
    "rclone/password".recipients = [ "ghost" ];
    "access-tokens/github".recipients = [ "ghost" ];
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
