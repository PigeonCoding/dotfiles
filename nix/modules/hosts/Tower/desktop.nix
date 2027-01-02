{ ... }:

{
  services = {
    displayManager.sddm.enable = true;
    desktopManager.plasma6.enable = true;

    xserver = {
      enable = true;
      xkb = {
        layout = "us";
        model = "pc105+inet";
        options = "terminate:ctrl_alt_bksp";
      };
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

  qt = {
    enable = true;
    platformTheme = "kde";
    style = "breeze";
  };
}
