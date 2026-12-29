local nix = require("lua2nix")
local config = nix.arg("config")

local cfg = nix.config()

local pkgs = nix.arg("pkgs")
cfg.environment.systemPackages = {nix.p(pkgs, "konsave")}

cfg.systemd.tmpfiles.rules = {
  nix.interpolate(
    "L+ ",
    config.users.users.pigeon.home,
    "/.config/konsave - - - - ",
    nix.path("/dotfiles/konsave")
  ),
}

return cfg
