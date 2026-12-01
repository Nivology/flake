{ self, ... }: {
  hjem = {
    extraModules = [ self.hjemModules.default ];
    clobberByDefault = true;
  };
}
