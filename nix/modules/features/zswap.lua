local nix = require("lua2nix")

local cfg = nix.config()

cfg.boot.zswap.enable = true

return cfg
