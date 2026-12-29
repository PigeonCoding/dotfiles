local nix = require("lua2nix")

local cfg = nix.config()

cfg.programs.zsh.enable = true
cfg.programs.zsh.interactiveShellInit = nix.interpolate(
  "source ",
  nix.path("/dotfiles/zsh"),
  "/.zshrc"
)

return cfg
