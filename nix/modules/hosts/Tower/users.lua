local nix = require("lua2nix")
local pkgs = nix.arg("pkgs")

local cfg = nix.config()

cfg.users.mutableUsers = true;

cfg.users.users.pigeon = {
  isNormalUser = true;
  description = "pigeon";
  home = "/home/pigeon";
  shell = pkgs.zsh;
  extraGroups = {
    "networkmanager",
    "wheel",
    "video",
    "render",
    "docker",
    "libvirtd",
    "lp",
    "i2c",
    "uucp",
    "cups",
  };
  packages = {
    pkgs.kdePackages.kate,
    pkgs.thunderbird,
  };
}

cfg.users.users.papa = {
  isNormalUser = true;
  home = "/home/papa";
  shell = pkgs.bash;
  extraGroups = {
    "wheel",
  };
}

return cfg
