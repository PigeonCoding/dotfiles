{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    kitty
    fira-code
  ];

  # systemd.tmpfiles.rules = [
  #   "L+ ${config.users.users.pigeon.home}/.config/kitty - - - - /dotfiles/kitty"
  # ];
}
