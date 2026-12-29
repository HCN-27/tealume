#!/usr/bin/env bash
# Tealume: развёртывание Ubuntu ARM в PRoot. Запускать в Termux:
#   bash scripts/termux-bootstrap.sh
# Скрипт идемпотентен: повторный запуск обновляет гостевую систему.
set -euo pipefail

REPO_DIR="$(cd "$(dirname "$0")/.." && pwd)"

pkg update -y
pkg install -y proot-distro pulseaudio

ROOTFS="$PREFIX/var/lib/proot-distro/installed-rootfs/ubuntu"
if [ ! -d "$ROOTFS" ]; then
    proot-distro install ubuntu
fi

# --shared-tmp нужен для сокета Termux:X11 и PulseAudio внутри гостя
proot-distro login ubuntu --shared-tmp \
    --bind "$REPO_DIR:/mnt/tealume-src" \
    -- bash /mnt/tealume-src/scripts/ubuntu-setup.sh

echo
echo "Готово. Запуск рабочего стола из Termux:"
echo "  bash scripts/tealume-start-termux.sh"
