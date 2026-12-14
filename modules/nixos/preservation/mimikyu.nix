{ config, lib, ... }:
let
  user = "mimikyu";
in
{
  preservation.preserveAt."/persist".users.${user} =
    lib.mkIf (config.users.users.${user}.enable or false)
      {
        commonMountOptions = [
          "x-gdu.hide"
          "x-gvfs-hide"
        ];

        directories = [
          # keep-sorted start

          ".cache/direnv/layouts"
          ".cache/myx"
          ".cache/neomutt"
          ".cache/nix"
          ".cache/tack"
          ".config/legcord"
          ".config/zen"
          ".local/share/nushell"
          "Desktop"
          "Documents"
          "Downloads"
          "Music"
          "Pictures"
          "Projects"
          "Public"
          "Templates"
          "Videos"

          # keep-sorted end
        ]
        ++ lib.optionals config.services.oo7.enable [
          {
            directory = ".local/share/keyrings";
            mode = "0700";
          }
        ];
      };
}
