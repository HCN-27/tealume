#!/usr/bin/env bash
# Tealume: запуск рабочего стола из Termux (PulseAudio + Termux:X11 + PRoot).
#   bash scripts/tealume-start-termux.sh
set -euo pipefail

REPO_DIR="$(cd "$(dirname "$0")/.." && pwd)"

# Звук: PulseAudio в Termux, гость подключается по TCP на 127.0.0.1
if ! pulseaudio --check 2>/dev/null; then
    pulseaudio --start --exit-idle-time=-1 \
        --load="module-native-protocol-tcp auth-ip-acl=127.0.0.1 auth-anonymous=1"
fi

# X-сервер: Termux:X11 (pkg install x11-repo && pkg install termux-x11-nightly,
# плюс APK Termux:X11). Разрешение 720x1600 задаётся в настройках приложения.
# Если используешь VNC — запусти свой X-сервер и убери этот блок.
if command -v termux-x11 >/dev/null 2>&1; then
    if [ ! -S "$TMPDIR/.X11-unix/X0" ]; then
        termux-x11 :0 >/dev/null 2>&1 &
        sleep 1
    fi
    am start --user 0 -n com.termux.x11/com.termux.x11.MainActivity >/dev/null 2>&1 || true
else
    echo "termux-x11 не найден: ожидаю внешний X-сервер (VNC) на DISPLAY=:0" >&2
fi

# --shared-tmp: сокет X-сервера из Termux виден гостю как /tmp/.X11-unix/X0
exec proot-distro login ubuntu --shared-tmp \
    --bind "$REPO_DIR:/root/tealume" \
    -- bash /root/tealume/scripts/start-tealume.sh
