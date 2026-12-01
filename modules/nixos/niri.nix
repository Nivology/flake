{ config, ... }: {
  programs.niri.useNautilus = false;
  xdg.portal.xdgOpenUsePortal = config.programs.niri.enable;
}
