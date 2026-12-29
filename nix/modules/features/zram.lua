
local nix = require("lua2nix")

local cfg = nix.config()


cfg.services["zram-generator"].enable = true
cfg.services["zram-generator"].settings["zram0"]["zram-size"] = 7875
cfg.services["zram-generator"].settings["zram0"]["compression-algorithm"] = "zstd"

return cfg