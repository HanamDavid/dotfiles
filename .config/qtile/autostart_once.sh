#!/bin/bash

xrandr --output HDMI-1-0 --auto --primary --output HDMI-1 --auto --left-of HDMI-1-0
picom --config /home/david/.config/picom/picom.conf &
setxkbmap us &

# --- Configuración de GNOME Keyring / Secret Service ---
# Inicia el demonio y CONFIGURA LAS VARIABLES DE ENTORNO en este shell.
eval $(/usr/bin/gnome-keyring-daemon --start --components=ssh,secrets)

dbus-update-activation-environment --all > /dev/null &


exit 0 # Asegura que el script sale limpiamente
