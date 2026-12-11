{ osConfig, config, ... }: {
  xdg.state.files."nh/github-token".source = osConfig.sops.templates."github-token".path;
  xdg.config.files."myx/config.toml".source = osConfig.sops.templates."myx-config.toml".path;

  xdg.config.files."sops/age/keys.txt".source = osConfig.sops.secrets."${config.user}/age/key".path;

  files.".ssh/id_ed25519".source = osConfig.sops.secrets."${config.user}/ssh/ed25519".path;
  files.".ssh/id_mldsa44_ed25519".source =
    osConfig.sops.secrets."${config.user}/ssh/mldsa44-ed25519".path;
}
