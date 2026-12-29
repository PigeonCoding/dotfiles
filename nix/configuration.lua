-- NixOS configuration expressed with lua2nix.
-- Modules live in modules/*.lua and are merged directly into configuration.nix.
-- Regenerate everything by compiling only this file:
--   lua2nix configuration.lua

local nix = require("lua2nix")
local dotfiles = require("dotfiles")
local lib = nix.arg("lib")

-- dotfiles.cloneDotfiles()

local cfg = nix.config()

local file = io.open("/etc/hostname", "r")
local hardware
local hostname
if file then
  hostname = file:read("*a"):gsub("^%s+", ""):gsub("%s+$", "")
  file:close()
  print(hostname)
else
  print("Could not open file")
end

if hostname == "archlinux" then
  hardware = nix.path("./hardware-configuration.nix.tower")
elseif hostname == "NixOS" then
  hardware = nix.path("./hardware-configuration.nix.VM")
end


cfg.imports = nix.list {
  hardware,
}

local list = {
  "modules/settings.lua",
  "modules/boot.lua",
  "modules/networking.lua",
  "modules/desktop.lua",
  "modules/programs.lua",
  "modules/features/helix.lua",
  "modules/features/kitty.lua",
  "modules/features/konsave.lua",
  "modules/features/zsh.lua",
  "modules/hardware.lua",
  "modules/printing.lua",
  "modules/users.lua",
  "modules/packages.lua"
}

if hostname == "archlinux" then
  table.insert(list, "modules/features/zram.lua")
end

-- return nix.merge(cfg)

local merged = nix.merge(cfg, table.unpack(list))

merged.environment.systemPackages = lib.unique(merged.environment.systemPackages)

return merged