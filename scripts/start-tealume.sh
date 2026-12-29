#!/usr/bin/env bash
# Tealume: запуск рабочего стола внутри гостевой Ubuntu.
# X-сервер ожидается снаружи proot (Termux:X11 или VNC), звук — PulseAudio
# из Termux. Обычно вызывается через scripts/tealume-start-termux.sh.
set -euo pipefail

export DISPLAY="${DISPLAY:-:0}"
export PULSE_SERVER="${PULSE_SERVER:-127.0.0.1}"

# proot-distro login не проходит через PAM — берём локаль вручную
if [ -z "${LANG:-}" ] && [ -r /etc/default/locale ]; then
    . /etc/default/locale
    export LANG
fi

export XDG_RUNTIME_DIR="${XDG_RUNTIME_DIR:-/tmp/runtime-$(id -u)}"
mkdir -p "$XDG_RUNTIME_DIR"
chmod 700 "$XDG_RUNTIME_DIR"

# Дублирует /etc/profile.d/tealume.sh на случай запуска не из login-shell
case ":${XDG_CONFIG_DIRS:-/etc/xdg}:" in
  *:/usr/share/tealume/xdg:*) ;;
  *) export XDG_CONFIG_DIRS="/usr/share/tealume/xdg:${XDG_CONFIG_DIRS:-/etc/xdg}" ;;
esac

# lxqt-session читает session.conf (window_manager=openbox),
# поднимает панель и автозапуск picom из XDG-каталогов Tealume.
exec dbus-launch --exit-with-session lxqt-session
