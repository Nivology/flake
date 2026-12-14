{ inputs, self, ... }: {
  imports = [ inputs.hjem.nixosModules.default ];

  hjem.extraModules = [ self.hjemModules.default ];
}
