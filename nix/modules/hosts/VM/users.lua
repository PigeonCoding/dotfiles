local nix = require("lua2nix")
local pkgs = nix.arg("pkgs")

local cfg = nix.config()

cfg.users.users.pigeon = {
  isNormalUser = true,
  description = "pigeon",
  home = "/home/pigeon",
  shell = pkgs.zsh,
  extraGroups = {
    "wheel",
  },
}

return cfg
