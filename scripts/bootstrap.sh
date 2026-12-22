#!/usr/bin/env bash

# When i switch to Artix this script will install all the packages i currently use.
# This script requires root privileges, for obvious reasons.

set -euo pipefail

if [[ $EUID -ne 0 ]]; then
  echo "Run as root" >&2
  exit 1
fi

pkgs=(
  alacritty base base-devel bspwm btop clang cmake curl dmenu fastfetch fd feh
  ffmpeg fzf gcc git github-cli lazygit librewolf luarocks make man-db
  man-pages neovim nodejs npm picom polybar python-mutagen python-pip
  python-pynvim ripgrep rust starship sxhkd tmux tree-sitter-cli
  ttf-0xproto-nerd ttf-iosevka-nerd ttf-iosevkaterm-nerd ttf-profont-nerd unzip
  valgrind wget xorg-server xorg-xinit yt-dlp
)

pacman -Syu --needed "${pkgs[@]}"
