#!/bin/bash

# Terminar instâncias já em execução do Waybar
killall -q waybar

# Aguardar até que os processos tenham sido encerrados
while pgrep -u $UID -x waybar >/dev/null; do sleep 1; done

# Lançar o Waybar
waybar -c ~/.config/waybar/config.jsonc -s ~/.config/waybar/style.css &
