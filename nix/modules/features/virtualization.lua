local nix = require("lua2nix")
local pkgs = nix.arg("pkgs")

local cfg = nix.config()

cfg.virtualisation.libvirtd.enable = true
cfg.virtualisation.libvirtd.qemu.swtpm.enable = true

cfg.systemd.services.libvirtd.serviceConfig.TimeoutStopSec = 10

cfg.environment.systemPackages = nix.pkgs_list(pkgs, {
  "libguestfs",
  "qemu",
  "swtpm",
  "virt-manager",
})

return cfg
