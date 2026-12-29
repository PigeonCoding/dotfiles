-- NixOS configuration expressed with lua2nix.
-- Regenerate everything by compiling only this file:
--   lua2nix configuration.lua

Helper = require("helper")

local hostname = M.hostname()

-- local cfg = require("modules.hosts.VM.main")

if hostname == "archlinux" then
  return require("modules/hosts/Tower/main")
elseif hostname == "NixOS" then
  return require("modules/hosts/VM/main")
end

-- return cfg

-- local f = Helper.crawl_directory(".")

-- local nix = require("lua2nix")
-- local dotfiles = require("dotfiles")
-- local lib = nix.arg("lib")

-- -- dotfiles.cloneDotfiles()

-- local cfg = nix.config()

-- local hardware = "none"


-- cfg.imports = nix.list {
--   hardware,
-- }

-- local list = {
--   f["settings"],
--   f["boot"],
--   f["networking"],
--   f["desktop"],
--   f["programs"],
--   f["helix"],
--   f["kitty"],
--   f["konsave"],
--   f["zsh"],
--   f["hardware"],
--   f["printing"],
--   f["users"],
--   f["packages"],
-- }

-- if hostname == "archlinux" then
--   table.insert(list, "modules/features/zram.lua")
-- end

-- local merged = nix.merge(cfg, table.unpack(list))

-- merged.environment.systemPackages = lib.unique(merged.environment.systemPackages)

-- return merged
