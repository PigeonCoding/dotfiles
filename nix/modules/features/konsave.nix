{ config, pkgs, ... }:

{
  environment.systemPackages = [
    pkgs.konsave
  ];

  # systemd.tmpfiles.rules = [
  #   "L+ ${config.users.users.pigeon.home}/.config/konsave - - - - /dotfiles/konsave"
  # ];
}
