local nix = require("lua2nix")
local config = nix.arg("config")

local cfg = nix.config()

local pkgs = nix.arg("pkgs")
cfg.environment.systemPackages = nix.pkgs_list(pkgs, {
  "helix",
})

cfg.environment.sessionVariables.EDITOR = "hx"
cfg.environment.sessionVariables.SUDO_EDITOR = "hx"

--cfg.systemd.tmpfiles.rules = {
--  nix.interpolate(
 --   "L+ ",
  --  config.users.users.pigeon.home,
  --  "/.config/helix - - - - ",
  --  nix.path("/dotfiles/helix")
 -- ),
-- }

return cfg
