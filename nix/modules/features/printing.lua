local nix = require("lua2nix")
local pkgs = nix.arg("pkgs")

local cfg = nix.config()

cfg.services.printing.enable = true
cfg.services.printing.browsing = true
cfg.services.printing.webInterface = true
cfg.services.printing.drivers = nix.list {
  pkgs["canon-cups-ufr2"],
  pkgs.gutenprint,
  pkgs["foomatic-db-ppds"],
  pkgs["foomatic-db-engine"],
  pkgs.ghostscript,
}

cfg.hardware.sane.enable = true
cfg.hardware.sane.extraBackends = nix.list {
  pkgs["sane-airscan"],
}

cfg.environment.systemPackages = nix.pkgs_list(pkgs, {
  "cups",
  "cups-pk-helper",
  "foomatic-db",
  "foomatic-db-engine",
  "foomatic-db-ppds",
  "ghostscript",
  "gutenprint",
  "sane-airscan",
  "simple-scan",
  "system-config-printer",
})


return cfg
