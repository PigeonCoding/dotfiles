{ pkgs, ... }:

{
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
    extraPackages = with pkgs; [
      intel-media-driver
      intel-compute-runtime
      libva-utils
    ];
  };

  # hardware.bluetooth.enable = true;
  # hardware.i2c.enable = true;
  # hardware.uinput.enable = true;
}