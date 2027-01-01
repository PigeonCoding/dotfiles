{ ... }:

{
  imports = [
    ../../../hardware-configuration.Perch.nix
    ./bootloader.nix
    # ./desktop.nix
    ./hardware.nix
    ./networking.nix
    ./programs.nix
    ./settings.nix
    ./users.nix
    ../../features/zsh.nix
    ../../features/helix.nix
  ];
  #  (server icon)
  environment.sessionVariables.PS1 = "";
  networking.hostName = "Perch";
}