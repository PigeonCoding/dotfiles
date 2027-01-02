{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    niri
    waybar
    swaylock
    xwayland-satellite
  ];

  security.polkit.enable = true;
  services.gnome.gnome-keyring.enable = true;

  # environment.sessionVariables = {
  # };

  systemd.tmpfiles.rules = [
    "L+ ${config.users.users.pigeon.home}/.config/niri - - - - /dotfiles/${config.networking.hostName}/niri"
  ];
}
