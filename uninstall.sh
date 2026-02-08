#!/bin/bash
set -e

sudo systemctl disable --now kbd-backlight.service 2>/dev/null || true
sudo rm -f /etc/systemd/system/kbd-backlight.service
sudo rm -f /usr/local/bin/kbd-backlight-handler
sudo systemctl daemon-reload

echo "kbd-backlight service removed."
