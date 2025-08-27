#!/bin/bash
# Script: install-avro-full.sh
# Purpose: Install IBus, Avro Phonetic, set Ctrl+Space shortcut, restart IBus

set -e

echo "Updating system packages..."
sudo apt update

echo "Installing required packages..."
sudo apt install -y ibus ibus-gtk ibus-gtk3 curl

# Download and install latest ibus-avro
echo "Downloading and installing ibus-avro..."
sudo apt install -y software-properties-common
sudo add-apt-repository -y ppa:ibus-avro/developers
sudo apt update
sudo apt install -y ibus-avro

# Set Ctrl+Space as the shortcut for switching input sources
echo "Setting Ctrl+Space as input source switch shortcut..."
gsettings set org.gnome.desktop.wm.keybindings switch-input-source "['<Control>space']"
gsettings set org.gnome.desktop.wm.keybindings switch-input-source-backward "['<Shift><Control>space']"

# Restart IBus
echo "Restarting IBus..."
ibus restart || true

# Make this script executable
chmod +x install-avro-full.sh

# Open Region & Language settings for adding Avro manually
echo "Opening Input Source Settings..."
gnome-control-center region &

echo "✅ All done! Add Bangla (Avro Phonetic) in Input Sources if not added automatically."
