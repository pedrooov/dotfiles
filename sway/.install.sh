#!/bin/bash

set -e
chmod +x ~/.config/waybar/launch.sh

# Atualiza o sistema
sudo pacman -Syu

# Instala os pacotes necessários
sudo pacman -S --needed \
  sway \
  waybar \
  grim \
  slurp \
  wl-clipboard \
  swaylock \
  nautilus \
  vivaldi \
  swaybg \
  wlsunset \
  dex \
  networkmanager \
  network-manager-applet \
  pipewire \
  pipewire-pulse \
  wireplumber \
  brightnessctl \
  kitty \
  rofi \
  mako \
  ttf-jetbrains-mono-nerd

