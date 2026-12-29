local nix = require("lua2nix")
local pkgs = nix.arg("pkgs")

local cfg = nix.config()

cfg.boot.loader["systemd-boot"].enable = true
cfg.boot.loader.efi.canTouchEfiVariables = true
cfg.boot.kernelPackages = pkgs.linuxPackages_latest
cfg.boot.consoleLogLevel = 3
cfg.boot.zswap.enable = true

cfg.boot.kernel.sysctl["vm.page-cluster"] = 3
cfg.boot.kernel.sysctl["vm.swappiness"] = 100
cfg.boot.kernel.sysctl["vm.vfs_cache_pressure"] = 100
cfg.boot.kernel.sysctl["kernel.sysrq"] = 16
cfg.boot.kernel.sysctl["net.ipv4.ip_forward"] = 1

cfg.boot.kernelModules = nix.list {
  "coretemp",
  "nct6775",
}

cfg.services["zram-generator"].enable = true
cfg.services["zram-generator"].settings["zram0"]["zram-size"] = 7875
cfg.services["zram-generator"].settings["zram0"]["compression-algorithm"] = "zstd"

return cfg
