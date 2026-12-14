{
  inputs,
  config,
  pkgs,
  lib,
  ...
}:
{
  imports = [ inputs.sops-nix.nixosModules.default ];

  sops = {
    age.keyFile = "/var/lib/sops-nix/key.txt";
    defaultSopsFile = inputs.secrets + "/sops/hosts/common.yaml";
    validateSopsFiles = true;

    secrets = lib.mkIf config.sops.enable (
      {
        "access-tokens/github" = { };
      }
      // lib.optionalAttrs config.preservation.enable {
        "rclone/password" = { };
        "restic/password" = { };
      }
    );

    templates = {
      "nix-tokens.conf" = {
        file =
          (pkgs.formats.nixConf {
            inherit (config.nix) package;
            inherit (config.nix.package.out) version;
          }).generate
            "nix-tokens.conf"
            {
              extra-access-tokens = "github.com=${config.sops.placeholder."access-tokens/github"}";
            };

        group = "wheel";
        mode = "0440";
      };

      "restic-rclone.ini".content = lib.mkIf config.preservation.enable (
        lib.generators.toINI { } {
          mega = {
            type = "mega";
            user = "felipesdrs@hotmail.com";
            pass = config.sops.placeholder."rclone/password";
          };
        }
      );
    };
  };
}
