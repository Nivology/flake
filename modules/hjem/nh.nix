{ osConfig, ... }: {
  xdg.state.files."nh/github-token".source = osConfig.sops.templates."github-token".path;
}
