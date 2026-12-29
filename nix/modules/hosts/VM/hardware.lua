local nix = require("lua2nix")
local pkgs = nix.arg("pkgs")

local cfg = nix.config()

cfg.hardware.graphics.enable = true
cfg.hardware.graphics.enable32Bit = true
cfg.hardware.graphics.extraPackages = nix.list {
  pkgs["intel-media-driver"],
  pkgs["intel-compute-runtime"],
  pkgs["libva-utils"],
}

cfg.hardware.bluetooth.enable = true
cfg.hardware.i2c.enable = true
cfg.hardware.uinput.enable = true

return cfg
