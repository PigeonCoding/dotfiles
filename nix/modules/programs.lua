local nix = require("lua2nix")

local cfg = nix.config()

cfg.programs.firefox.enable = true
cfg.programs["nix-ld"].enable = true

cfg.programs.steam.enable = true
cfg.programs.steam.remotePlay.openFirewall = true
cfg.programs.steam.dedicatedServer.openFirewall = true
cfg.programs.steam.localNetworkGameTransfers.openFirewall = true

cfg.programs.kdeconnect.enable = true
cfg.programs.kdeconnect.openFirewall = true
cfg.programs.gamemode.enable = true

return cfg
