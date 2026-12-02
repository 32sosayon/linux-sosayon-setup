#!/usr/bin/env bash
set -euo pipefail

printf '== Recursos ==\n'
free -h
printf '\n== Disco ==\n'
df -h "$HOME"
printf '\n== Procesos que más CPU usan ==\n'
ps -eo pid,comm,%cpu,%mem,rss --sort=-%cpu | head -12
printf '\n== Presión de memoria/IO ==\n'
cat /proc/pressure/memory
cat /proc/pressure/io
printf '\n== Servicios fallidos ==\n'
systemctl --failed --no-pager || true
systemctl --user --failed --no-pager || true
