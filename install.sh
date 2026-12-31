#!/usr/bin/env bash

set -euo pipefail

noBackups=false

while getopts ":N" opt; do
  case "$opt" in
  N)
    noBackups=true
    ;;
  \?)
    echo "Usage: $0 [-N]" >&2
    exit 1
    ;;
  esac
done
shift $((OPTIND - 1))

backupsRoot="$HOME/.my-dotfiles/backups"
backups="$backupsRoot/$(date +%Y%m%d-%H%M%S)"

mkdir -p "$backups"
mkdir -p "$HOME/.config/"

prevPath=(
  "$HOME/.config/alacritty"
  "$HOME/.bashrc"
  "$HOME/.config/bspwm"
  "$HOME/.config/btop/btop.conf"
  "$HOME/.clang-format"
  "$HOME/.config/clangd"
  "$HOME/.config/nvim"
  "$HOME/.config/picom"
  "$HOME/.config/polybar"
  "$HOME/.config/starship.toml"
  "$HOME/.config/sxhkd"
  "$HOME/.tmux.conf"
  "$HOME/.xinitrc"
)
newPath=(
  "$HOME/.my-dotfiles/alacritty"
  "$HOME/.my-dotfiles/bash/.bashrc"
  "$HOME/.my-dotfiles/bspwm"
  "$HOME/.my-dotfiles/btop/btop.conf"
  "$HOME/.my-dotfiles/clang-format/.clang-format"
  "$HOME/.my-dotfiles/clangd"
  "$HOME/.my-dotfiles/nvim"
  "$HOME/.my-dotfiles/picom"
  "$HOME/.my-dotfiles/polybar"
  "$HOME/.my-dotfiles/starship/starship.toml"
  "$HOME/.my-dotfiles/sxhkd"
  "$HOME/.my-dotfiles/tmux/.tmux.conf"
  "$HOME/.my-dotfiles/xinit/.xinitrc"
)

for i in "${!prevPath[@]}"; do
  prev="${prevPath[$i]}"
  new="${newPath[$i]}"
  if [[ -L "$prev" ]]; then
    rm "$prev"
  elif [[ -e "$prev" ]]; then
    mv "$prev" "$backups"
  fi
  mkdir -p "$(dirname "$prev")"
  ln -sfn "$new" "$prev"
done

if [[ "$noBackups" == true ]]; then
  rm -rf "$backupsRoot"
fi
