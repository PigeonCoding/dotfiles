local nix = require("lua2nix")
local config = nix.arg("config")
local pkgs = nix.arg("pkgs")

local cfg = nix.config()

cfg.hardware.graphics.enable = true
cfg.hardware.graphics.enable32Bit = true
cfg.hardware.graphics.extraPackages = nix.list {
  pkgs["intel-media-driver"],
  pkgs["intel-compute-runtime"],
  pkgs["libva-utils"],
}

cfg.hardware.nvidia.open = false
cfg.hardware.nvidia.modesetting.enable = true
cfg.hardware.nvidia.nvidiaSettings = true
cfg.hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.latest

cfg.hardware["steam-hardware"].enable = true
cfg.hardware.bluetooth.enable = true
cfg.hardware.i2c.enable = true
cfg.hardware.uinput.enable = true

return cfg
