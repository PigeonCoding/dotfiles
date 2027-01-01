{ pkgs, ... }:

{
  boot.loader = {
    grub = {
      enable = true;
      device = "nodev";
      efiSupport = true;
      useOSProber = true;
      # Do not enable efiInstallAsRemovable: it only writes EFI/BOOT/BOOTX64.EFI
      # and never adds GRUB to the EFI BootOrder, so firmware keeps booting
      # the old systemd-boot entry.
    };
    efi.canTouchEfiVariables = true;
  };

  boot.kernelPackages = pkgs.linuxPackages_latest;
  boot.consoleLogLevel = 6;

  boot.kernelParams = [
    "intel_iommu=on"
    "iommu=pt"
    "vfio-pci.ids=8086:4692"
    "vfio-pci.disable_vga=1"
    "snd_hda_core.gpu_bind=0"
  ];

  boot.initrd.kernelModules = [
    "vfio_pci"
    "vfio"
    "vfio_iommu_type1"
  ];

  boot.kernel.sysctl = {
    "vm.page-cluster" = 3;
    "vm.swappiness" = 100;
    "vm.vfs_cache_pressure" = 100;
    "kernel.sysrq" = 16;
    "net.ipv4.ip_forward" = 1;
  };

  boot.kernelModules = [
    "coretemp"
    "nct6775"
  ];

  boot.blacklistedKernelModules = [ "i915" ];

}
