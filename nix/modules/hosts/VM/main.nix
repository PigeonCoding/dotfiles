{ ... }:

{
  imports = [
    ../../../hardware-configuration.VM.nix
    ./bootloader.nix
    ./desktop.nix
    ./hardware.nix
    ./networking.nix
    ./programs.nix
    ./settings.nix
    ./users.nix
    ../../features/zsh.nix
    ../../features/helix.nix
  ];

  environment.sessionVariables.PS1 = "";
}
