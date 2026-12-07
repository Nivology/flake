{
  inputs,
  config,
  pkgs,
  lib,
  ...
}:
{
  sops =
    let
      owner = "mimikyu";
      group = "users";
    in
    {
      secrets = lib.mkIf config.sops.enable (
        let
          sopsFile = inputs.secrets + "/sops/users/${owner}.yaml";
        in
        {
          "${owner}/password" = {
            inherit sopsFile;
            key = "password";
            neededForUsers = true;
          };

          "${owner}/age-key" = {
            inherit owner group sopsFile;
            key = "age-key";
          };

          "${owner}/spotify/client-id" = {
            inherit owner group sopsFile;
            key = "spotify/client-id";
          };
        }
        // lib.optionalAttrs config.services.openssh.enable {
          "${owner}/ssh-key" = {
            inherit owner group sopsFile;
            key = "ssh-key";
          };
        }
      );

      templates = {
        "myx-config.toml" = {
          inherit owner group;
          file = (pkgs.formats.toml { }).generate "myx-config.toml" {
            client_id = config.sops.placeholder."mimikyu/spotify/client-id";
            protocol = "kitty";
            bitrate = 320;
          };
        };

        /*
          This will be here until nh can read tokens from nix.conf:
          https://github.com/nix-community/nh/issues/720
        */
        "github-token" = {
          inherit owner group;
          content = config.sops.placeholder."access-tokens/github";
        };
      };
    };
}
