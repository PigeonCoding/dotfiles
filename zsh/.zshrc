# ============================================================================
# Self-contained zsh config (no oh-my-zsh)
#
# Everything this config needs lives in this directory:
#   lib/      - replicated oh-my-zsh lib files (with omz internals in compat.zsh)
#   plugins/  - plugin files, including copies of system-wide plugins
#   themes/   - robbyrussell theme
#   fzf/      - fzf shell integration files
#
# Point $ZDOTDIR at this directory (or symlink ~/.zshrc -> zsh/zshrc) to use it.
# ============================================================================

ZEN_HOME="${${(%):-%x}:A:h}"
ZEN_CACHE_DIR="${XDG_CACHE_HOME:-$HOME/.cache}/zsh"
export ZSH_CACHE_DIR="$ZEN_CACHE_DIR"
mkdir -p "$ZEN_CACHE_DIR"

# ----------------------------------------------------------------------------
# Completion (must run before plugins so `compdef` works)
# ----------------------------------------------------------------------------
fpath=("$ZEN_HOME/lib" $fpath)
autoload -Uz compaudit compinit zrecompile
compinit -i -d "$ZEN_CACHE_DIR/zcompdump"

# ----------------------------------------------------------------------------
# Lib files (port of oh-my-zsh/lib, self-contained)
# ----------------------------------------------------------------------------
for _zen_lib in "$ZEN_HOME"/lib/*.zsh(N); do
  source "$_zen_lib"
done
unset _zen_lib

# ----------------------------------------------------------------------------
# Plugins
# ----------------------------------------------------------------------------
for _zen_plugin in "$ZEN_HOME"/plugins/*/*.plugin.zsh(N); do
  source "$_zen_plugin"
done
unset _zen_plugin

# ----------------------------------------------------------------------------
# Theme (robbyrussell)
# ----------------------------------------------------------------------------
source "$ZEN_HOME/themes/robbyrussell.zsh-theme"

# set completion colors to be the same as `ls`, after theme has been loaded
[[ -z "$LS_COLORS" ]] || zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"

export PATH="/home/pigeon/.local/bin:$PATH"

# [ -s "/home/pigeon/.bun/_bun" ] && source "/home/pigeon/.bun/_bun"

alias cls="clear"
alias upd="yay -Syu --noconfirm && flatpak update -y"
alias pupd="sudo pacman -Syu --noconfirm && flatpak update -y"
alias reshade="$HOME/Applications/reshade-linux.sh"
alias nvbun="__NV_PRIME_RENDER_OFFLOAD=1 __NV_DISABLE_EXPLICIT_SYNC=1 bun"
alias c="codium"
alias clean="rm -rf ~/.cache/yay && sudo pacman -Scc --noconfirm && sudo journalctl --vacuum-size=500M && sudo rm -r /var/cache/pacman/pkg/* && flatpak uninstall --unused && sudo rm -rfv /var/tmp/flatpak-cache-*"
alias z="zeditor"

alias gap="git add --patch"
alias gl='git log --graph --all --pretty=format:"%C(magenta)%h %C(white) %an  %ar%C(blue)  %D%n%s%n"'
alias l="eza -la --group-directories-first"
alias ll="eza -l --group-directories-first"

alias cpr="rsync -Pr"
eval $(ssh-agent) > /dev/null && ssh-add ~/.ssh/default 2> /dev/null

alias mirrors2="curl -s 'https://archlinux.org/mirrorlist/?protocol=http&protocol=https&use_mirror_status=on' | sed -e 's/^#Server/Server/' -e '/^#/d' | rankmirrors -n 10 -"

export SUDO_EDITOR=hx
export QT_QPA_PLATFORMTHEME="qt6ct"

alias mermaid="docker run --platform linux/amd64 --publish 8000:8080 ghcr.io/mermaid-js/mermaid-live-editor"

start_oracle() {
  if docker ps -a --format '{{.Names}}' | grep -q '^oracle-xe$'; then
    docker start oracle-xe
  else
    docker run -d \
      --name oracle-xe \
      -p 1521:1521 \
      -p 5500:5500 \
      -e ORACLE_PASSWORD=aniswassim \
      --shm-size=1g \
      gvenzl/oracle-xe:21-slim
  fi
}
stop_oracle()  { docker stop oracle-xe; }
logs_oracle()  { docker logs -f oracle-xe; }
shell_oracle() { docker exec -it -u oracle oracle-xe bash; }

alias sqlplus="rlwrap --always-readline docker exec -it -u oracle oracle-xe sqlplus pigeon/pigeon@//localhost:1521/XEPDB1"

nrb() {
  /dotfiles/nix/flakes/mister-download-manager/latest.sh &&
    nix flake update --flake path:/dotfiles &&
    sudo nixos-rebuild switch --flake path:/dotfiles || return

  # KDE/Plasma refresh (skipped when not in a Plasma session or without Plasma tools)  
  if (( $+commands[kbuildsycoca6] )) && [[ "${XDG_CURRENT_DESKTOP:-}" == *KDE* ]]; then    
    dbus-send --session --type=signal /KIconLoader org.kde.KIconLoader.iconChanged int32:0 &&
      kbuildsycoca6 --noincremental &&
      systemctl --user restart plasma-plasmashell
  fi

  flatpak update
}

alias nd="nix develop -c zsh"
alias laz="lazygit"
