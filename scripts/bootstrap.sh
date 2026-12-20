#!/usr/bin/env bash

# When i switch to Artix this script will install all the packages i currently use.
# This script requires root privileges, for obvious reasons.

set -euo pipefail

if [[ $EUID -ne 0 ]]; then
  echo "Run as root" >&2
  exit 1
fi

pkgs=(
  base base-devel btop clang cmake fastfetch fd ffmpeg fzf gcc git github-cli
  lazygit luarocks make man-pages man-db neovim nodejs npm python-mutagen
  python-pip python-pynvim ripgrep starship tmux tree-sitter-cli valgrind wget
  yt-dlp alacritty bspwm dmenu feh librewolf picom polybar sxhkd
  ttf-0xproto-nerd ttf-profont-nerd unzip xorg-server xorg-xinit rust
)

pacman -Syu --needed "${pkgs[@]}"
