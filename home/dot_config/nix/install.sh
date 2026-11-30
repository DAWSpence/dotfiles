if [ ! "$(command -v nix)" ]; then
  # curl -L https://nixos.org/nix/install | sh -s -- --daemon 
  curl --proto '=https' --tlsv1.2 -sSf -L https://nixos.org/nix/install | sh -s -- --daemon
fi

nix profile install $XDG_CONFIG_HOME/nix
