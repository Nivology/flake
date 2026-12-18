{ inputs, ... }: {
  imports = [ inputs.sops-nix.nixosModules.default ];

  sops = {
    age.keyFile = "/var/lib/sops-nix/key.txt";
    defaultSopsFile = inputs.secrets + "/sops/hosts/common.yaml";
    validateSopsFiles = true;
  };
}
