local nix = require("lua2nix")
local pkgs = nix.arg("pkgs")

local cfg = nix.config()

cfg.programs.zsh.enable = true
cfg.programs.zsh.interactiveShellInit = nix.interpolate(
  "source ",
  nix.path("/dotfiles/zsh"),
  "/.zshrc\n",
  'PS1="' .. Name .. ' $PS1"\n'
)

cfg.environment.systemPackages = nix.pkgs_list(pkgs, {
  "fzf",
  "git",
  "eza"
})


return cfg
