#!/bin/bash
set -e

# Check dependencies
for cmd in evtest brightnessctl; do
    if ! command -v "$cmd" &>/dev/null; then
        echo "Error: '$cmd' is required. Install it first."
        echo "  Arch: sudo pacman -S $cmd"
        echo "  Debian/Ubuntu: sudo apt install $cmd"
        echo "  Fedora: sudo dnf install $cmd"
        exit 1
    fi
done

# Install handler script
sudo install -m 755 kbd-backlight-handler /usr/local/bin/kbd-backlight-handler

# Install and enable systemd service
sudo install -m 644 kbd-backlight.service /etc/systemd/system/kbd-backlight.service
sudo systemctl daemon-reload
sudo systemctl enable --now kbd-backlight.service

echo "Installed and started kbd-backlight.service"
echo "Press F5/F6 to test keyboard backlight."
