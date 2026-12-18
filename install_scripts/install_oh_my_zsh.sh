#!/bin/sh
set -e

omz_dir="$HOME/.oh-my-zsh"
autosuggestions_dir="${ZSH_CUSTOM:-$omz_dir/custom}/plugins/zsh-autosuggestions"

if [ ! -d "$omz_dir" ]; then
  # KEEP_ZSHRC: ikke overskriv den symlenkede .zshrc fra dette repoet
  RUNZSH=no CHSH=no KEEP_ZSHRC=yes sh -c \
    "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
else
  printf 'oh-my-zsh finnes allerede i %s; hopper over.\n' "$omz_dir"
fi

if [ ! -d "$autosuggestions_dir" ]; then
  git clone https://github.com/zsh-users/zsh-autosuggestions "$autosuggestions_dir"
else
  printf 'zsh-autosuggestions finnes allerede i %s; hopper over.\n' "$autosuggestions_dir"
fi
