export XDG_CONFIG_HOME="$HOME/.config"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_CACHE_HOME="$HOME/.cache"
export XDG_STATE_HOME="$HOME/.local/state"
export ZSH_CONFIG_DIR="$XDG_CONFIG_HOME/zsh"
export BASH_CONFIG_DIR="$XDG_CONFIG_HOME/bash"

export LANG="en_US.UTF-8"
export LANGUAGE="en"
export HOSTFILE=~/.ssh/known_hosts
export LOGNAME=$(id -un)

HISTSIZE=1000
HISTFILESIZE=2000
HISTCONTROL="erasedups:ignoreboth"

# Don't record some commands
export HISTIGNORE="&:[ ]*:exit:ls:bg:fg:history:clear"

# Use standard ISO 8601 timestamp
# %F equivalent to %Y-%m-%d
# %T equivalent to %H:%M:%S (24-hours format)
HISTTIMEFORMAT='%F %T'

case "$TERM" in
xterm-color | *-256color) color_prompt=yes ;;
esac


#default editor
if test -n "$(command -v nvim)"; then

  EDITOR=nvim
  VISUAL=nvim
else

  EDITOR=vim
  VISUAL=vim
fi
export EDITOR VISUAL


#default pager
if test -n "$(command -v less)"; then

  PAGER="less"
  MANPAGER="$PAGER"
else
  PAGER="more"
  MANPAGER="$PAGER"
fi
export PAGER MANPAGER



#display
if [ -z $DISPLAY ]; then
  export DISPLAY="$(tail -1 /etc/resolv.conf | cut -d' ' -f2):0"
fi

[ -x /usr/bin/lesspipe ] && eval "$(SHELL=/bin/sh lesspipe)"


#paths
paths=(
  $HOME/bin
  $HOME/.local/bin
  $XDG_CONFIG_HOME
  $XDG_DATA_HOME
  $XDG_CACHE_HOME
  $XDG_STATE_HOME
  /usr/sbin
  /usr/local/sbin
)

for paths in "${paths[@]}"; do
  PATH="$PATH:$paths"
done

export PATH


#external files
_external_files=(
  $XDG_CONFIG_HOME/shell-common/aliases/*
  $XDG_CONFIG_HOME/shell-common/scripts/*
)

for externs in "${_external_files[@]}"; do
 for files in "$externs"; do
  source $files
 done 
done
