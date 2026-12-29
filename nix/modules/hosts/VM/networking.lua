local nix = require("lua2nix")

local cfg = nix.config()

cfg.networking.networkmanager.enable = true
-- cfg.networking.networkmanager.wifi.backend = "iwd"
-- cfg.networking.networkmanager.wifi.powersave = false
cfg.networking.firewall.enable = false

cfg.services.timesyncd.enable = true
cfg.services.resolved.enable = true
cfg.services.resolved.settings.Resolve.DNS = nix.list {
  "1.1.1.1",
  "8.8.8.8"
}

cfg.services.openssh.enable = true
cfg.services.openssh.openFirewall = true
cfg.services.openssh.settings.PubkeyAuthentication = true
cfg.services.openssh.settings.PasswordAuthentication = true
cfg.services.openssh.settings.KbdInteractiveAuthentication = false
cfg.services.openssh.settings.UsePAM = true
cfg.services.openssh.settings.PrintMotd = false

return cfg
