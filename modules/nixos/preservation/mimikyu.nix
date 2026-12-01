{ config, lib, ... }:
let
  inherit (config.services) oo7;
in
{
  preservation.preserveAt."/persist".users.mimikyu = {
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
    ++ lib.optionals oo7.enable [
      {
        directory = ".local/share/keyrings";
        mode = "0700";
      }
    ];
  };
}
