{
  inputs,
  config,
  lib,
  ...
}:
let
  inherit (config.services) openssh;
  inherit (config.system) etc;
in
{
  sops = {
    age.keyFile = "/var/lib/sops-nix/key.txt";
    defaultSopsFile = inputs.secrets + "/sops/hosts/common.yaml";
    validateSopsFiles = false;

    secrets = lib.mkIf config.sops.enable (
      {
        "access-tokens/github" = { };
      }
      // lib.optionalAttrs openssh.enable {
        "ssh_key" = {
          sopsFile = inputs.secrets + "/sops/hosts/${config.networking.hostName}.yaml";
          mode = "0600";
          path = lib.mkIf (etc.overlay.enable -> etc.overlay.mutable) "/etc/ssh/ssh_host_ed25519_key";
        };
      }
      // lib.optionalAttrs config.preservation.enable {
        "rclone/password" = { };
        "restic/password" = { };
      }
      // lib.mergeAttrsList (
        map (
          username:
          let
            sopsFile = inputs.secrets + "/sops/users/${username}.yaml";
          in
          {
            "${username}/password" = {
              inherit sopsFile;
              key = "password";
              neededForUsers = true;
            };

            "${username}/age_key" = {
              inherit sopsFile;
              key = "age_key";
              owner = username;
              group = "users";
              mode = "0600";
            };

            "${username}/ssh_key" = lib.mkIf openssh.enable {
              inherit sopsFile;
              key = "ssh_key";
              owner = username;
              group = "users";
              mode = "0600";
            };

            "${username}/spotify/client_id" = {
              inherit sopsFile;
              key = "spotify/client_id";
              owner = username;
              group = "users";
              mode = "0600";
            };
          }
        ) (builtins.attrNames (lib.filterAttrs (_: user: user.isNormalUser or false) config.users.users))
      )
    );

    templates = {

      /*
        This will be here until nh can read tokens from nix.conf:
        https://github.com/nix-community/nh/issues/720
      */
      # "github-token" = {
      #   content = config.sops.placeholder."access-tokens/github";
      #   owner = "mimikyu";
      #   group = "users";
      #   mode = "0600";
      # };
    };
  };
}
