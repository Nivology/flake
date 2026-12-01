{ self, config, ... }: {
  nixpkgs.pkgs = self.legacyPackages.${config.nixpkgs.hostPlatform.system};
}
