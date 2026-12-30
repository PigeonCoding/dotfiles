local nix = require("lua2nix")
local lib = nix.arg("lib")

Name = ""

local cfg = nix.config()

local f = Helper.crawl_directory("/dotfiles/nix/modules/features")
Helper.merge_into(f, Helper.crawl_directory("/dotfiles/nix/modules/hosts/Tower"))

cfg.imports = nix.list {
  nix.path("./hardware-configuration.Tower.nix"),
}

cfg.networking.hostName = "Tower";

local list = {
  f["bootloader"],
  f["desktop"],
  f["hardware"],
  f["networking"],
  f["programs"],
  f["settings"],
  f["users"],
  f["zsh"],
  f["konsave"],
  f["nvidia"],
  f["printing"],
  f["helix"],
  f["kitty"],
  f["zen-browser"],
  f["virtualization"],
  f["zram"],
}

cfg.environment.sessionVariables.PATH = { "/lua2nix" }

local merged = nix.merge(cfg, table.unpack(list))

merged.environment.systemPackages = lib.unique(merged.environment.systemPackages)

return merged
