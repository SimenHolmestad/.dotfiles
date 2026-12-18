#!/bin/sh
set -e

config_dir="${XDG_CONFIG_HOME:-$HOME/.config}"
nvim_dir="$config_dir/nvim"

if [ -e "$nvim_dir" ] || [ -L "$nvim_dir" ]; then
  printf 'Neovim configuration already exists at %s; skipping clone.\n' "$nvim_dir"
  exit 0
fi

mkdir -p "$config_dir"
git clone git@github.com:SimenHolmestad/nvim.git "$nvim_dir"
