local nix = require("lua2nix")
local pkgs = nix.arg("pkgs")

local cfg = nix.config()

cfg.boot.loader.grub.enable = true
cfg.boot.loader.grub.device = "nodev"
cfg.boot.loader.grub.efiSupport = true
cfg.boot.loader.efi.canTouchEfiVariables = true
cfg.boot.loader.grub.useOSProber = true
-- Do not enable efiInstallAsRemovable: it only writes EFI/BOOT/BOOTX64.EFI
-- and never adds GRUB to the EFI BootOrder, so firmware keeps booting
-- the old systemd-boot entry.


cfg.boot.kernelPackages = pkgs.linuxPackages_latest
cfg.boot.consoleLogLevel = 6

cfg.boot.kernel.sysctl["vm.page-cluster"] = 3
cfg.boot.kernel.sysctl["vm.swappiness"] = 100
cfg.boot.kernel.sysctl["vm.vfs_cache_pressure"] = 100
cfg.boot.kernel.sysctl["kernel.sysrq"] = 16
cfg.boot.kernel.sysctl["net.ipv4.ip_forward"] = 1

cfg.boot.kernelModules = nix.list {
  "coretemp",
  "nct6775",
}

return cfg
