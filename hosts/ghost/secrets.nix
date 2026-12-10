{
  inputs,
  config,
  lib,
  ...
}:
{
  sops.secrets = lib.mkIf (config.sops.enable && config.services.openssh.enable) (
    lib.genAttrs [ "ssh/mldsa44-ed25519" "ssh/ed25519" ] (_: {
      sopsFile = inputs.secrets + "/sops/hosts/${config.networking.hostName}.yaml";
    })
  );
}
