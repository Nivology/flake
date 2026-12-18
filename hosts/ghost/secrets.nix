{
  inputs,
  config,
  lib,
  ...
}:
{
  sops.secrets = lib.mkIf (config.sops.enable && config.services.openssh.enable) {
    "ssh/mldsa44-ed25519".sopsFile = inputs.secrets + "/sops/hosts/${config.networking.hostName}.yaml";
  };
}
