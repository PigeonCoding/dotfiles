-- NixOS configuration expressed with lua2nix.
-- Modules live in modules/*.lua and are merged directly into configuration.nix.
-- Regenerate everything by compiling only this file:
--   lua2nix configuration.lua

local nix = require("lua2nix")
local dotfiles = require("dotfiles")

-- dotfiles.cloneDotfiles()


local cfg = nix.config()
cfg.imports = nix.list {
  nix.path("./hardware-configuration.nix"),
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
