local nix = require("lua2nix")
local lib = nix.arg("lib")

Name = "VM"

local cfg = nix.config()

local f = Helper.crawl_directory("/dotfiles/nix/modules/features")

Helper.merge_into(f, Helper.crawl_directory("/dotfiles/nix/modules/hosts/VM"))


cfg.imports = nix.list {
  nix.path("./hardware-configuration.VM.nix"),
}

local list = {
  f["helix"],
  f["kitty"],
  f["zsh"],
  f["bootloader"],
  f["desktop"],
  f["settings"],
  f["users"],
  f["hardware"],
  f["networking"],
  f["programs"],
}

cfg.environment.sessionVariables.PATH = { "/lua2nix" }
cfg.environment.sessionVariables.PS1 = ""

local merged = nix.merge(cfg, table.unpack(list))

merged.environment.systemPackages = lib.unique(merged.environment.systemPackages)

return merged
