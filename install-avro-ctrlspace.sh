#!/bin/bash
# Avro Phonetic Setup Script for Ubuntu 24.04
# Installs ibus-avro, sets Ctrl+Space shortcut, restarts IBus

set -e

echo "Updating system..."
sudo apt update

echo "Installing required packages..."
sudo apt install -y ibus ibus-gtk ibus-gtk3 ibus-avro

echo "Setting Ctrl+Space shortcut for input switching..."
gsettings set org.gnome.desktop.wm.keybindings switch-input-source "['<Control>space']"
gsettings set org.gnome.desktop.wm.keybindings switch-input-source-backward "['<Shift><Control>space']"

echo "Restarting IBus..."
ibus restart || true

echo "Opening Region & Language settings to add Avro manually..."
gnome-control-center region &

echo "Done! Add Bangla (Avro Phonetic) in Input Sources manually if not added automatically."
