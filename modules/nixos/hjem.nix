{ inputs, self, ... }: {
  imports = [ inputs.hjem.nixosModules.default ];

  hjem = {
    specialArgs = { inherit inputs self; };
    extraModules = [ self.hjemModules.default ];
  };
}
