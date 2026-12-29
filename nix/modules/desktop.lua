local nix = require("lua2nix")

local cfg = nix.config()

cfg.services.displayManager.sddm.enable = true
cfg.services.desktopManager.plasma6.enable = true

cfg.services.xserver.enable = true
cfg.services.xserver.xkb.layout = "us"
cfg.services.xserver.xkb.model = "pc105+inet"
cfg.services.xserver.xkb.options = "terminate:ctrl_alt_bksp"
cfg.services.xserver.videoDrivers = nix.list {
  "nvidia",
}

cfg.services.libinput.enable = true
cfg.services.flatpak.enable = true

cfg.services.pipewire.enable = true
cfg.services.pipewire.alsa.enable = true
cfg.services.pipewire.alsa.support32Bit = true
cfg.services.pipewire.pulse.enable = true

cfg.security.rtkit.enable = true

return cfg
