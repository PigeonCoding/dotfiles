{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs.cudaPackages; [
    cuda_cudart
    cuda_nvcc
    cudatoolkit
  ];

  hardware.nvidia = {
    open = false;
    modesetting.enable = true;
    nvidiaSettings = true;
    package = config.boot.kernelPackages.nvidiaPackages.latest;
  };

  hardware.nvidia-container-toolkit.enable = true;

  services.xserver.videoDrivers = [
    "nvidia"
  ];
}
