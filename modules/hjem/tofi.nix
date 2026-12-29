{ pkgs, lib, ... }: {
  xdg.config.files."tofi/config" = {
    generator = lib.generators.toKeyValue { };
    value = {
      font = "Monospace";

      num-results = 5;
      result-spacing = 15;

      width = "100%";
      height = "100%";
      outline-width = 0;
      border-width = 0;
      padding-top = "35%";
      padding-left = "35%";

      hide-cursor = true;
      matching-algorithm = "fuzzy";
      drun-launch = true;

      include = pkgs.fetchurl {
        name = "tofi-colors.conf";
        url = "https://raw.githubusercontent.com/catppuccin/tofi/refs/heads/main/themes/catppuccin-mocha";
        hash = "sha256-epKCz6gAHq3euR80UkGRuSu+l0xaSZc8zKzUjSuUf0Y=";
      };
    };
  };
}
