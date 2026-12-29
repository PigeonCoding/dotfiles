local nix = require("lua2nix")
local cfg = nix.config()

cfg.networking.hostName = "NixOS"

cfg.nix.settings["experimental-features"] = nix.list {
  "nix-command",
  "flakes",
}
cfg.nixpkgs.config.allowUnfree = true
cfg.time.timeZone = "Africa/Algiers"

cfg.i18n.defaultLocale = "en_GB.UTF-8"
cfg.i18n.extraLocaleSettings.LC_ADDRESS = "en_GB.UTF-8"
cfg.i18n.extraLocaleSettings.LC_IDENTIFICATION = "en_GB.UTF-8"
cfg.i18n.extraLocaleSettings.LC_MEASUREMENT = "fr_FR.UTF-8"
cfg.i18n.extraLocaleSettings.LC_MONETARY = "ar_DZ.UTF-8"
cfg.i18n.extraLocaleSettings.LC_NAME = "en_GB.UTF-8"
cfg.i18n.extraLocaleSettings.LC_NUMERIC = "en_GB.UTF-8"
cfg.i18n.extraLocaleSettings.LC_PAPER = "en_GB.UTF-8"
cfg.i18n.extraLocaleSettings.LC_TELEPHONE = "ar_DZ.UTF-8"
cfg.i18n.extraLocaleSettings.LC_TIME = "en_GB.UTF-8"
cfg.i18n.inputMethod.enable = true
cfg.i18n.inputMethod.type = "fcitx5"
-- cfg.i18n.inputMethod.fcitx5.waylandFrontend = true

cfg.system.stateVersion = "26.11"

return cfg