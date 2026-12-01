{ config, ... }: {
  security = {
    run0 = {
      enableSudoAlias = true;
      wheelNeedsPassword = false;
    };

    sudo.enable = !config.security.run0.enable;
  };
}
