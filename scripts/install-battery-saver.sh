#!/usr/bin/env bash
set -euo pipefail

repo="$(CDPATH='' cd -- "$(dirname -- "$0")/.." && pwd)"
mkdir -p "$HOME/.local/bin" "$HOME/.config/systemd/user"
install -m 755 "$repo/scripts/sosayon-battery-saver" "$HOME/.local/bin/sosayon-battery-saver"
install -m 644 "$repo/systemd/sosayon-battery-saver.service" \
  "$HOME/.config/systemd/user/sosayon-battery-saver.service"
install -m 644 "$repo/systemd/sosayon-battery-saver.timer" \
  "$HOME/.config/systemd/user/sosayon-battery-saver.timer"
systemctl --user daemon-reload
systemctl --user enable --now sosayon-battery-saver.timer
systemctl --user start sosayon-battery-saver.service
echo "Activo. Umbral: 20% (cámbialo con SOSAYON_BATTERY_THRESHOLD si lo ejecutas manualmente)."
