#!/bin/bash

# Log the variables for debugging
echo "Scheme: $SCHEME_NAME | Flavour: $SCHEME_FLAVOUR | Mode: $SCHEME_MODE | Variant: $SCHEME_VARIANT"
echo "Colors:"
echo $SCHEME_COLOURS

# ~/.config/caelestia/posthooks/cursor.sh
~/.config/caelestia/posthooks/slack.sh

# Caelestia Greeter Dynamic theme sync.
sudo -n astra-airlock --sync
sudo /usr/local/bin/bibata-caelestia-builder

# Fixing some stuff for GTK theme
# current=$(gsettings get org.gnome.desktop.interface color-scheme)
#
# if [[ "$current" == "'prefer-dark'" ]]; then
#     gsettings set org.gnome.desktop.interface color-scheme 'prefer-light'
#     gsettings set org.gnome.desktop.interface gtk-theme 'Adwaita'
# else
#     gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'
#     gsettings set org.gnome.desktop.interface gtk-theme 'Adwaita-dark'
# fi
