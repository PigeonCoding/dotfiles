{ pkgs, ... }:

{
  users.users.pigeon = {
    isNormalUser = true;
    description = "pigeon";
    home = "/home/pigeon";
    shell = pkgs.zsh;
    extraGroups = [
      "wheel"
    ];
  };
}
