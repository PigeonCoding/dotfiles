local nix = require("lua2nix")
local config = nix.arg("config")

local cfg = nix.config()

local pkgs = nix.arg("pkgs")
cfg.environment.systemPackages = nix.pkgs_list(pkgs, {
  "cudaPackages.cuda_cudart",
  "cudaPackages.cuda_nvcc",
  "cudaPackages.cudatoolkit",
})

cfg.hardware.nvidia.open = false
cfg.hardware.nvidia.modesetting.enable = true
cfg.hardware.nvidia.nvidiaSettings = true
cfg.hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.latest
cfg.services.xserver.videoDrivers = nix.list {
  "nvidia",
}
cfg.hardware["nvidia-container-toolkit"].enable = true;

return cfg
