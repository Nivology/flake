{ config, lib, ... }: {
  services.openssh = {
    enableRecommendedAlgorithms = false;

    generateHostKeys = !config.sops.enable;
    hostKeys = lib.optionals config.sops.enable (
      map
        (type: {
          inherit (config.sops.secrets."ssh/${type}") path;
          inherit type;
        })
        [
          "mldsa44-ed25519"
          "ed25519" # Termius doesn't support hybrid keys yet
        ]
    );

    knownHosts."github.com".publicKey =
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOMqqnkVzrm0SdG6UOoqKLsabgH5C9okWi0dh2l9GKJl";

    settings = {
      PermitRootLogin = "no";
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;

      KexAlgorithms = [
        "mlkem768x25519-sha256"
        "sntrup761x25519-sha512"
      ];

      Ciphers = [
        "chacha20-poly1305@openssh.com"
        "aes256-gcm@openssh.com"
      ];

      Macs = [
        "hmac-sha2-512-etm@openssh.com"
        "hmac-sha2-256-etm@openssh.com"
      ];
    };
  };
}
