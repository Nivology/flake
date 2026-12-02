{ config, pkgs, ... }: {
  security.nix-secrets.defaultRecipients = [ "mimikyu" ];

  secrets = {
    ssh-key.path = "${config.directory}/.ssh/id_ed25519";
    "ufrgs/password" = { };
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

  # files.".ssh/id_ed25519".source = config.secrets."ssh-key".path;
  # xdg.config.files."sops/age/keys.txt".source = config.secrets."age-key".path;
  # xdg.config.files."myx/config.toml".source = config.templates."myx-config.toml".path;

  /*
    This will be here until nh can read tokens from nix.conf:
    https://github.com/nix-community/nh/issues/720
  */
  # xdg.state.files."nh/github-token".source = config.secrets."github-token".path;
}
