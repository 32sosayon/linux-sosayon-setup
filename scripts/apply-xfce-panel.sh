#!/usr/bin/env bash
set -euo pipefail

command -v xfconf-query >/dev/null || {
  echo "No se encontró xfconf-query. Ejecuta este script desde una sesión XFCE."
  exit 1
}

panel="/panels/panel-1"
config="${HOME}/.config/xfce4/xfconf/xfce-perchannel-xml/xfce4-panel.xml"
backup_dir="${HOME}/.config/xfce4/backups"
stamp="$(date +%Y%m%d-%H%M%S)"

mkdir -p "$backup_dir"
if [[ -f "$config" ]]; then
  cp -a "$config" "$backup_dir/xfce4-panel-${stamp}.xml"
  echo "Copia: $backup_dir/xfce4-panel-${stamp}.xml"
fi

xfconf-query -c xfce4-panel -p "${panel}/mode" -n -t int -s 1
xfconf-query -c xfce4-panel -p "${panel}/position" -s "p=7;x=0;y=0"
xfconf-query -c xfce4-panel -p "${panel}/length" -t double -s 100
xfconf-query -c xfce4-panel -p "${panel}/size" -t int -s 40
xfconf-query -c xfce4-panel -p "${panel}/icon-size" -t int -s 24
xfconf-query -c xfce4-panel -p "${panel}/background-style" -n -t int -s 1
xfconf-query -c xfce4-panel -p "${panel}/background-color" -t string -s "rgba(23,19,47,0.18)"
xfconf-query -c xfce4-panel -p "${panel}/position-locked" -t bool -s false
xfconf-query -c xfce4-panel -p "${panel}/autohide-behavior" -n -t int -s 2
xfconf-query -c xfce4-panel -p "/plugins/plugin-2/show-labels" -n -t bool -s false
xfconf-query -c xfce4-panel -p "/plugins/plugin-1/show-button-title" -n -t bool -s false
xfconf-query -c xfce4-panel -p "/plugins/plugin-1/show-button-icon" -n -t bool -s true

xfce4-panel -r
echo "Panel aplicado. Clic derecho en el panel → Panel → Añadir nuevos elementos para añadir lanzadores."
