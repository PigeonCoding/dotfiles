{ ... }:

{
  networking = {
    networkmanager = {
      enable = true;
      wifi.powersave = false;
    };
    firewall.enable = false;
  };

  services = {
    timesyncd.enable = true;

    resolved = {
      enable = true;
      settings.Resolve.DNS = [
        "86.54.11.1"
        "1.1.1.1"
        "1.0.0.1"
        "8.8.8.8"
        "8.8.4.4"
      ];
    };

    openssh = {
      enable = true;
      openFirewall = true;
      settings = {
        PubkeyAuthentication = true;
        PasswordAuthentication = false;
        KbdInteractiveAuthentication = false;
        UsePAM = true;
        PrintMotd = false;
      };
    };
  };

  services.vnstat.enable = true;
}
