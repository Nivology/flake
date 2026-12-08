{
  networking = {
    hostName = "ghost";

    useNetworkd = true;
    useDHCP = false;
    nftables.enable = true;

    wireless.iwd = {
      enable = true;
      settings.Network.EnableIPv6 = false;
    };
  };

  systemd.network = {
    netdevs."10-bond0" = {
      netdevConfig = {
        Kind = "bond";
        Name = "bond0";
        MACAddress = "06:F7:E2:F0:75:74";
      };

      bondConfig = {
        Mode = "active-backup";
        PrimaryReselectPolicy = "better";
      };
    };

    networks = {
      "20-enp7s0" = {
        matchConfig.Name = "enp7s0";
        networkConfig = {
          Bond = "bond0";
          PrimarySlave = true;
        };
      };

      "20-wlan0" = {
        matchConfig.Name = "wlan0";
        networkConfig.Bond = "bond0";
      };

      "30-bond0" = {
        matchConfig.Name = "bond0";
        networkConfig.DHCP = "yes";
        dhcpV4Config.UseDNS = false;
        dhcpV6Config.UseDNS = false;
      };
    };
  };
}
