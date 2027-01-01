{ ... }:

{
  networking = {
    networkmanager = {
      enable = true;
      # wifi.backend = "iwd";
      # wifi.powersave = false;
    };
    firewall.enable = false;
  };

  services = {
    timesyncd.enable = true;

    resolved = {
      enable = true;
      settings.Resolve.DNS = [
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
        PasswordAuthentication = true;
        KbdInteractiveAuthentication = false;
        UsePAM = true;
        PrintMotd = false;
      };
    };
  };
}
