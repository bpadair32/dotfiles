#!/bin/bash
# Set up a Mac from this repo: ~/repos/dotfiles/macos/setup.sh
# Needs Homebrew. Safe to re-run; never replaces a real file.
set -euo pipefail

DOTFILES="$HOME/repos/dotfiles"

link() {
  local src="$DOTFILES/$1" tgt="$2"
  if [[ -e "$tgt" && ! -L "$tgt" ]]; then
    echo "SKIPPED $tgt: a real file is already there, move it and re-run" >&2
    return
  fi
  mkdir -p "$(dirname "$tgt")"
  ln -sfn "$src" "$tgt"
  echo "linked  $tgt"
}

link macos/zshenv         "$HOME/.zshenv"
link macos/hammerspoon.lua "$HOME/.hammerspoon/init.lua"
link macos/kitty.conf     "$HOME/.config/kitty/kitty.conf"
link zshrc                "$HOME/.config/zsh/.zshrc"
link zsh_plugins.txt      "$HOME/.config/zsh/zsh_plugins.txt"
link p10k.zsh             "$HOME/.config/zsh/.p10k.zsh"
link alias.sh             "$HOME/alias.sh"
link functions.sh         "$HOME/functions.sh"
link greeting.sh          "$HOME/greeting.sh"
link tmux.conf            "$HOME/.tmux.conf"
link gitconfig            "$HOME/.gitconfig"
link nvim                 "$HOME/.config/nvim"
link lazygit              "$HOME/.config/lazygit"

# zsh won't create these itself, and loses history without them
mkdir -p "$HOME/.cache/zsh" "$HOME/.local/state/zsh"

# ~/.tmux is a real directory here: the repo's tmux/plugins entries clone empty
if [[ ! -d "$HOME/.tmux/plugins/tpm" ]]; then
  git clone --depth=1 https://github.com/tmux-plugins/tpm "$HOME/.tmux/plugins/tpm"
fi

brew bundle --file "$DOTFILES/macos/Brewfile"
