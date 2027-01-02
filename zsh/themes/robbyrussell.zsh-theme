# Full prompt: directory + git info on the first line, arrow on the second line
ZSH_THEME_ROBBYRUSSELL_PROMPT="%{$fg[cyan]%}%c%{$reset_color%}"
ZSH_THEME_ROBBYRUSSELL_PROMPT+=' $(git_prompt_info)'
ZSH_THEME_ROBBYRUSSELL_PROMPT+=$'\n'"%(?:%{$fg_bold[green]%}%1{➜%}:%{$fg_bold[red]%}%1{➜%}) %{$reset_color%}"

# Transient prompt: keep only the arrow line once a command is submitted
ZSH_THEME_ROBBYRUSSELL_TRANSIENT_PROMPT="%(?:%{$fg_bold[green]%}%1{➜%}:%{$fg_bold[red]%}%1{➜%}) %{$reset_color%}"

PROMPT="$ZSH_THEME_ROBBYRUSSELL_PROMPT"

ZSH_THEME_GIT_PROMPT_PREFIX="%{$fg_bold[blue]%}git:(%{$fg[red]%}"
ZSH_THEME_GIT_PROMPT_SUFFIX="%{$reset_color%} "
ZSH_THEME_GIT_PROMPT_DIRTY="%{$fg[blue]%}) %{$fg[yellow]%}%1{✗%}"
ZSH_THEME_GIT_PROMPT_CLEAN="%{$fg[blue]%})"

function _robbyrussell_transient_precmd() {
  PROMPT="$ZSH_THEME_ROBBYRUSSELL_PROMPT"
}

function _robbyrussell_accept_line() {
  PROMPT="$ZSH_THEME_ROBBYRUSSELL_TRANSIENT_PROMPT"
  zle reset-prompt
  zle .accept-line
}

autoload -Uz add-zsh-hook
add-zsh-hook precmd _robbyrussell_transient_precmd
zle -N accept-line _robbyrussell_accept_line
