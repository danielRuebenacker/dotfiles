#!/usr/bin/env bash

# set some options
shopt -s checkwinsize # update cols, lines after each command
shopt -s histappend   # append to history instead over overwrite after new shell

export XDG_DATA_HOME="$HOME/.local/share"
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_STATE_HOME="$HOME/.local/state"
export XDG_CACHE_HOME="$HOME/.cache"

export LESS_TERMCAP_mb=$'\E[01;31m'
export LESS_TERMCAP_md=$'\E[01;31m'
export LESS_TERMCAP_me=$'\E[0m'
export LESS_TERMCAP_se=$'\E[0m'
export LESS_TERMCAP_so=$'\E[01;44;33m'
export LESS_TERMCAP_ue=$'\E[0m'
export LESS_TERMCAP_us=$'\E[01;32m'

# some local env vars
if [ -f "$HOME/.local_env" ]; then
	source "$HOME/.local_env"
fi

# coloured ls (don't know why it doesnt work without it)
alias ls='ls --color=always'

# for qt
export QT_QPA_PLATFORMTHEME=qt5ct   # for Qt5

# set nvim as manpager
export MANPAGER='nvim +Man!'

# set nvim as editor
export EDITOR=nvim
export VISUAL=nvim

# ------------- Aliases ------------
# prefer trash
alias rm='trash -v'

# perform ls after cd
cd() { builtin cd "$@" && ls; }

# completion
source /usr/share/git/completion/git-prompt.sh
export GIT_PS1_SHOWCOLORHINTS=0
unset GIT_PS1_SHOWCOLORHINTS

# custom bash cli prompt
export PS1='\n\[\e[38;2;255;255;255m\]\w$(__git_ps1 " (%s)")\[\e[0m\]\n$(if [[ $? == 0 ]]; then echo "\[\e[38;2;255;251;0m\]❯"; else echo "\[\e[38;2;255;0;0m\]❯"; fi) \[\e[0m\]'

bind 'TAB: menu-complete'
bind 'set completion-ignore-case on'

alias f="tmux-sessioniser"
alias j=". ~/bin/j"
alias s=". ~/.bashrc"


alias code="code --enable-ozone --ozone-platform=wayland"
alias cr="mvn compile && mvn exec:java"

add_path() {
    [[ -z "$1" ]] && return
    [[ ":$PATH:" != *":$1:"* ]] && PATH="$1:$PATH"
}

# pipx stuff?
add_path "$HOME/.local/bin"
add_path "$HOME/.npm-global/bin"

add_path "$HOME/bin"
