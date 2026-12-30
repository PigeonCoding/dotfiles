{ pkgs, ... }:

{
  virtualisation.libvirtd = {
    enable = true;
    qemu.swtpm.enable = true;
  };

  systemd.services.libvirtd.serviceConfig.TimeoutStopSec = 10;

  environment.systemPackages = with pkgs; [
    libguestfs
    qemu
    swtpm
    virt-manager
    spice-gtk
  ];
}
