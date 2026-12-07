{
  inputs,
  config,
  lib,
  ...
}:
{
  sops.secrets = lib.optionalAttrs config.services.openssh.enable {
    "ssh-key".sopsFile = inputs.secrets + "/sops/hosts/${config.networking.hostName}.yaml";
  };
}
