-- NixOS configuration expressed with lua2nix.
-- Modules live in modules/*.lua and are merged directly into configuration.nix.
-- Regenerate everything by compiling only this file:
--   lua2nix configuration.lua

local nix = require("lua2nix")
local dotfiles = require("dotfiles")

-- dotfiles.cloneDotfiles()

local cfg = nix.config()

local file = io.open("/etc/hostname", "r")
local hardware
if file then
  local hostname = file:read("*a"):gsub("^%s+", ""):gsub("%s+$", "")

  if hostname == "archlinux" then
    hardware = nix.path("./hardware-configuration.nix.tower")
  elseif hostname == "NixOS" then
    hardware = nix.path("./hardware-configuration.nix.VM")
  end

  file:close()
  print(hostname)
else
  print("Could not open file")
end

cfg.imports = nix.list {
  hardware,
}


-- return nix.merge(cfg)

return nix.merge(cfg,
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
)
