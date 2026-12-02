{ config, lib, ... }: {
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

    files = lib.optionals config.security.nix-secrets.enable [
      {
        file = config.xdg.data.directory + "/age/keys.txt";
        inInitrd = true;
        configureParent = true;
        parent.mode = "0700";
      }
    ];
  };
}
