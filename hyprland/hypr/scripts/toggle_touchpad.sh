#!/bin/bash

# Nome do seu touchpad (visto no seu hyprctl devices)
TOUCHPAD="synps/2-synaptics-touchpad"
# Nome do seu mouse
MOUSE="xctech-wireless-receiver"

if hyprctl devices | grep -q "$MOUSE"; then
  hyprctl keyword "device[$TOUCHPAD]:enabled" false
else
  hyprctl keyword "device[$TOUCHPAD]:enabled" true
fi
