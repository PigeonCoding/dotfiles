local nix = require("lua2nix")
local pkgs = nix.arg("pkgs")

local cfg = nix.config()

cfg.boot.loader.grub.enable = true
cfg.boot.loader.grub.device = "nodev"
cfg.boot.loader.grub.efiSupport = true
cfg.boot.loader.efi.canTouchEfiVariables = true
cfg.boot.loader.grub.useOSProber = false;

cfg.boot.kernelPackages = pkgs.linuxPackages_latest
cfg.boot.consoleLogLevel = 6

return cfg