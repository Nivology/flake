{ config, lib, ... }: {
  services.openssh = {
    generateHostKeys = !config.security.nix-secrets.enable;
    hostKeys = lib.optionals config.security.nix-secrets.enable [
      {
        path = config.secrets."ssh-key".path;
        type = "ed25519";
      }
    ];

    knownHosts."github.com".publicKey =
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOMqqnkVzrm0SdG6UOoqKLsabgH5C9okWi0dh2l9GKJl";

    settings = {
      PermitRootLogin = "no";
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
    };
  };
}
