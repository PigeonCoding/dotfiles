{ pkgs, ... }:

{
  virtualisation.libvirtd = {
    enable = true;
    qemu.swtpm.enable = true;
  };

  systemd.services.libvirtd.serviceConfig.TimeoutStopSec = 10;
  networking.firewall.trustedInterfaces = [ "virbr0" ];

  environment.systemPackages = with pkgs; [
    libguestfs
    qemu
    swtpm
    virt-manager
    spice-gtk
  ];

  # systemd.services.libvirt-default-network = {
  #   description = "Start libvirt default network";
  #   after = [ "libvirtd.service" ];
  #   wantedBy = [ "multi-user.target" ];
  #   serviceConfig = {
  #     Type = "oneshot";
  #     RemainAfterExit = true;
  #     ExecStart = "${pkgs.libvirt}/bin/virsh net-start default";
  #     ExecStop = "${pkgs.libvirt}/bin/virsh net-destroy default";
  #     User = "root";
  #   };
  # };

  virtualisation.libvirtd.hooks.qemu = {
    start-network = pkgs.writeShellScript "start-network" ''
      set -eu

      vm="$1"
      event="$2"
      phase="$3"

      # Only run for the start event, before the VM is launched
      [ "$event" = "start" ] || exit 0
      [ "$phase" = "begin" ] || exit 0

      # Serialize concurrent VM starts
      exec 9>/run/libvirt/default-network.lock
      ${pkgs.util-linux}/bin/flock -x 9

      # Start the network only if it is not already active
      if ! ${pkgs.libvirt}/bin/virsh -c qemu:///system \
          net-info default 2>/dev/null | grep -qi 'Active:[[:space:]]*yes'; then
        ${pkgs.libvirt}/bin/virsh -c qemu:///system net-start default
      fi
    '';
  };
}
