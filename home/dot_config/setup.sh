#!/usr/bin/bash

INSTALL_OPTION=$1

#ensure bash config in system
if [ ! -f ~/.bashrc ]; then
  touch ~/.bashrc
  echo 'source $HOME/.config/bash/init.sh' > ~/.bashrc

else

  sed -i -E 's#source \$[A-Za-z_][A-Za-z0-9_]*\/[^[:space:]]*##g' .bashrc
  echo 'source $HOME/.config/bash/init.sh' | cat - ~/.bashrc > ~/.temp && mv ~/.temp ~/.bashrc
fi


#install nix and stuff or just source bash
if [ "$INSTALL_OPTION" == "full"]; then

  if [ ! "$(command -v nix)" ]; then
    curl --proto '=https' --tlsv1.2 -sSf -L https://nixos.org/nix/install | sh -s -- --daemon
    nix profile install $XDG_CONFIG_HOME/nix

  fi

else 
  source ~/.bashrc
  bash

fi




