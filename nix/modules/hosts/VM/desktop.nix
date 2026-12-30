{ ... }:

{
  services = {
    xserver = {
      enable = true;
      desktopManager.xfce.enable = true;
      xkb = {
        layout = "us";
        model = "pc105+inet";
        options = "terminate:ctrl_alt_bksp";
      };
    };

    displayManager = {
      sddm.enable = true;
      defaultSession = "xfce";
    };

    libinput.enable = true;
    flatpak.enable = true;

    pipewire = {
      enable = true;
      alsa = {
        enable = true;
        support32Bit = true;
      };
      pulse.enable = true;
    };
  };

  security.rtkit.enable = true;
}
