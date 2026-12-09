#!/bin/sh
# Credits: twpayne (author of chezmoi), Vantesh

set -e # -e: exit on error

#setups
GITHUB_NAME="DAWSpence"
bin_dir="$HOME/.local/bin"
chezmoi="$bin_dir/chezmoi"

#check if not in path
case :$PATH: in
  *:$bin_dir:*)
    ;;
  *)
    export PATH="$PATH:$chezmoi"
esac

sh -c "$(curl -fsSL https://git.io/chezmoi)" -- -b "$bin_dir"
$chezmoi init --branch="main" --apply $GITHUB_NAME 



