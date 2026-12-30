{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    helix
  ];

  environment.sessionVariables = {
    EDITOR = "hx";
    SUDO_EDITOR = "hx";
  };

  # systemd.tmpfiles.rules = [
  #   "L+ ${config.users.users.pigeon.home}/.config/helix - - - - /dotfiles/helix"
  # ];
}
