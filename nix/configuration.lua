-- NixOS configuration expressed with lua2nix.
-- Regenerate everything by compiling only this file:
--   lua2nix configuration.lua

Helper = require("helper")

-- M.runCmd("git clone git@github.com:PigeonCoding/dotfiles.git /dotfiles", "r")
-- M.runCmd("cd /dotfiles && git pull origin master", "r")

local hostname = M.hostname()

if hostname == "archlinux" then
  return require("modules/hosts/Tower/main")
elseif hostname == "NixOS" then
  return require("modules/hosts/VM/main")
end