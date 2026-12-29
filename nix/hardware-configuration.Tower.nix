{ lib, ... }:

{
  imports = [ ];

  boot.initrd.availableKernelModules = [
    "xhci_pci"
    "ahci"
    "usb_storage"
    "sd_mod"
    "sr_mod"
  ];
  boot.initrd.kernelModules = [ ];
  boot.kernelModules = [ "kvm-intel" ];
  boot.extraModulePackages = [ ];

  fileSystems."/" = {
    device = "/dev/disk/by-uuid/2d2aaa38-c989-436a-beb9-897fbcafb6cb";
    fsType = "ext4";
    options = [
      "rw"
      "relatime"
    ];
  };

  fileSystems."/boot" = {
    device = "/dev/disk/by-uuid/E3A8-EC6E";
    fsType = "vfat";
    options = [
      "rw"
      "relatime"
      "fmask=0022"
      "dmask=0022"
      "codepage=437"
      "iocharset=ascii"
      "shortname=mixed"
      "utf8"
      "errors=remount-ro"
    ];
  };

  fileSystems."/home" = {
    device = "/dev/disk/by-uuid/471efaa3-879f-49b3-acba-4f08d3c4ac8b";
    fsType = "ext4";
    options = [
      "rw"
      "relatime"
    ];
  };

  fileSystems."/home/pigeon/HDD" = {
    device = "/dev/disk/by-uuid/fb1cd543-b548-4a54-b7a7-c230695a5951";
    fsType = "ext4";
    options = [
      "nofail"
      "rw"
      "relatime"
    ];
    noCheck = true;
  };

  fileSystems."/home/pigeon/SSD" = {
    device = "/dev/disk/by-uuid/58ff166e-07c8-4b86-bf9f-ad9d873c8ca3";
    fsType = "ext4";
    options = [
      "nofail"
      "rw"
      "relatime"
    ];
    noCheck = true;
  };

  swapDevices = [
    {
      device = "/home/pigeon/SSD/swapfile";
      options = [
        "defaults"
        "nofail"
      ];
    }
  ];

  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  hardware.cpu.intel.updateMicrocode = lib.mkDefault true;
  hardware.enableRedistributableFirmware = lib.mkDefault true;
}
