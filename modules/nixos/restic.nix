{
  config,
  pkgs,
  lib,
  ...
}:
let
  snapshotDir = "/persist/.snapshot";
  command =
    action:
    toString [
      (lib.getExe pkgs.btrfs-progs)
      "subvolume"
      action
      snapshotDir
    ];
in
{
  services.restic.backups.impermanence = lib.mkIf config.preservation.enable {
    initialize = true;
    inhibitsSleep = true;

    repository = "rclone:mega:restic/" + config.networking.hostName;
    passwordFile = config.sops.secrets."restic/password".path;
    rcloneConfigFile = config.sops.templates."restic-rclone.ini".path;

    paths = [ snapshotDir ];
    exclude = lib.optionals config.services.qbittorrent.enable [ "qBittorrent/Torrents" ];

    backupPrepareCommand = command "snapshot -r";
    backupCleanupCommand = command "delete";

    timerConfig = {
      OnCalendar = "daily";
      Persistent = true;
      RandomizedDelaySec = "30m";
    };

    pruneOpts = [
      "--keep-daily 1"
      "--keep-monthly 3"
    ];
  };
}
