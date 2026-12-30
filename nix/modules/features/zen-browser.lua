local nix = require("lua2nix")

local cfg = nix.config()

cfg.environment.systemPackages = nix.list {
  nix.raw('args.inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default'),
}

return cfg
