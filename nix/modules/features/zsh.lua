local nix = require("lua2nix")
local pkgs = nix.arg("pkgs")

local cfg = nix.config()

cfg.programs.zsh.enable = true
--if Name and Name ~= "" then
--  cfg.programs.zsh.interactiveShellInit = nix.interpolate(
--    "source ",
--    nix.path("/dotfiles/zsh"),
--    "/.zshrc\n",
 --   "_set_ps1_prefix() {\n",
 --   '  [[ $PS1 == "', Name, ' "* ]] || PS1="', Name, ' $PS1"\n',
 --   "}\n",
 --   "autoload -Uz add-zsh-hook\n",
 --   "add-zsh-hook precmd _set_ps1_prefix\n"
--  )
--else
 -- cfg.programs.zsh.interactiveShellInit = nix.interpolate(
  --  "source ",
  --  nix.path("/dotfiles/zsh"),
  --  "/.zshrc"
--  )
-- end

cfg.environment.systemPackages = nix.pkgs_list(pkgs, {
  "fzf",
  "git",
  "eza"
})


return cfg
