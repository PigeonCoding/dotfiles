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
        "1.1.1.1"
        "8.8.8.8"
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
}
