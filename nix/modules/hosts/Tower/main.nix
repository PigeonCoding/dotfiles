{ ... }:

{
  imports = [
    ../../../hardware-configuration.Tower.nix
    ./bootloader.nix
    ./desktop.nix
    ./hardware.nix
    ./networking.nix
    ./programs.nix
    ./settings.nix
    ./users.nix
    ../../features/konsave.nix
    ../../features/nvidia.nix
    ../../features/printing.nix
    ../../features/virtualization.nix
    ../../features/zen-browser.nix
    ../../features/zram.nix
    ../../features/helix.nix
    ../../features/kitty.nix
    ../../features/zsh.nix
    ../../features/niri.nix
  ];

  networking.hostName = "Tower";
}
