local nix = require("lua2nix")

local cfg = nix.config()

cfg.networking.hostName = "NixOS"
cfg.networking.networkmanager.enable = true
cfg.networking.networkmanager.wifi.backend = "iwd"
cfg.networking.networkmanager.wifi.powersave = false
cfg.networking.firewall.enable = false

cfg.services.timesyncd.enable = true
cfg.services.resolved.enable = true
cfg.services.resolved.settings.Resolve.DNS = nix.list {
  "1.1.1.1#cloudflare-dns.com",
  "1.0.0.1#cloudflare-dns.com",
  "2606:4700:4700::1111#cloudflare-dns.com",
  "2606:4700:4700::1001#cloudflare-dns.com",
}

cfg.services.openssh.enable = true
cfg.services.openssh.openFirewall = false
cfg.services.openssh.settings.PubkeyAuthentication = true
cfg.services.openssh.settings.PasswordAuthentication = true
cfg.services.openssh.settings.KbdInteractiveAuthentication = false
cfg.services.openssh.settings.UsePAM = true
cfg.services.openssh.settings.PrintMotd = false

cfg.programs.ssh.hosts.laptop.order = 100
cfg.programs.ssh.hosts.laptop.HostName = "192.168.100.5"
cfg.programs.ssh.hosts.laptop.User = "pigeon"
cfg.programs.ssh.hosts["*"].order = 300
cfg.programs.ssh.hosts["*"].ServerAliveInterval = 60

return cfg
