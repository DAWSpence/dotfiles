#!/usr/bin/bash

#init
case $- in
*i*) ;;
*) return ;;
esac

source $HOME/.config/env.sh

#======================================================================
#variables, options
#======================================================================
unset MAILCHECK
set -o vi
set -o noclobber

# Prepend cd to directory names automatically
shopt -s autocd 2> /dev/null
# Correct spelling errors during tab-completion
shopt -s dirspell 2> /dev/null
# Correct spelling errors in arguments supplied to cd
shopt -s cdspell 2> /dev/null

# This allows you to bookmark your favorite places across the file system
# Define a variable containing a path and you will be able to cd into it regardless of the directory you're in
shopt -s cdable_vars


# shell opts. see bash(1) for details
shopt -s extglob                 >/dev/null 2>&1  
shopt -s hostcomplete            >/dev/null 2>&1  
shopt -u mailwarn                >/dev/null 2>&1

shopt -s histappend
shopt -s checkwinsize
shopt -s globstar


#enable posix completion
if ! shopt -oq posix; then
  if [ -f /usr/share/bash-completion/bash_completion ]; then
    . /usr/share/bash-completion/bash_completion
  elif [ -f /etc/bash_completion ]; then
    . /etc/bash_completion
  fi
fi



if [[ ${BASH_VERSION%%[0-9.]*} -gt 4 ]] then
  PROMPT_DIRTRIM=2
fi



if [ -x /usr/bin/dircolors ]; then
  test -r ~/.dircolors && eval "$(dircolors -b ~/.dircolors)" || eval "$(dircolors -b)"
  alias ls='ls --color=auto'
  alias dir='dir --color=auto'
  alias vdir='vdir --color=auto'
  alias grep='grep --color=auto'
  alias fgrep='fgrep --color=auto'
  alias egrep='egrep --color=auto'
fi



#======================================================================
#shell prompt
#======================================================================


PROMPT_COMMAND='PS1_CMD1=$(__git_ps1 " (%s)")'
PS1='\[\033[0;32m\]\u\[\033[00m\]@\[\033[0;36m\]\h\[\033[00m\]:\[\033[00m\]\w${PS1_CMD1} '
printf '\e[?12;25h'
printf '\e[2 q'




#======================================================================
#custom sourcing 
#======================================================================
# #scripts

source $BASH_CONFIG_DIR/scripts/functions.sh
source $BASH_CONFIG_DIR/scripts/git-prompt.sh

# #aliases
source $BASH_CONFIG_DIR/aliases/system.sh
source $BASH_CONFIG_DIR/aliases/docker.sh
source $BASH_CONFIG_DIR/aliases/nvim.sh
