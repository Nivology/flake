{
  system.stateVersion = "26.05";
  preservation.enable = true;
  sops.enable = true;
  time.timeZone = "America/Sao_Paulo";
  boot.zswap.enable = true;
  console.keyMap = "br-abnt2";
  fonts.fontconfig.enable = true;
  qt.enable = true;

  programs = {
    git.enable = true;
    msmtp.enable = true;
    nh.enable = true;
    niri.enable = true;
  };

  security = {
    nix-secrets.enable = true;
    rtkit.enable = true;
    run0.enable = true;
  };

  services = {
    oo7.enable = true;
    openssh.enable = true;
    playerctld.enable = true;
    qbittorrent.enable = true;
    resolved.enable = true;
    watt.enable = true;
  };

  # Closure size optimizations
  services.speechd.enable = false;
  programs.command-not-found.enable = false;
}
