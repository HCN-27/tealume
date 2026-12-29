#!/usr/bin/env bash
# Tealume: настройка гостевой Ubuntu. Запускается внутри proot от root,
# обычно через scripts/termux-bootstrap.sh.
set -euo pipefail

SRC_DIR="$(cd "$(dirname "$0")/.." && pwd)"

# PRoot: нет systemd и запуска сервисов, а у apt нет пользователя _apt
# для песочницы — отключаем попытки старта сервисов и песочницу.
printf '#!/bin/sh\nexit 101\n' > /usr/sbin/policy-rc.d
chmod 755 /usr/sbin/policy-rc.d
echo 'APT::Sandbox::User "root";' > /etc/apt/apt.conf.d/99tealume-proot

export DEBIAN_FRONTEND=noninteractive
apt-get update
apt-get install -y --no-install-recommends \
    dbus-x11 locales breeze-icon-theme fonts-dejavu-core x11-xserver-utils

# Русская локаль для интерфейса
sed -i 's/^# *\(ru_RU.UTF-8 UTF-8\)/\1/' /etc/locale.gen
locale-gen
update-locale LANG=ru_RU.UTF-8

# Пакет конфигов Tealume; apt подтянет зависимости рабочего стола
# (lxqt-panel, lxqt-session, openbox, picom, rofi) из Ubuntu ports.
bash "$SRC_DIR/packages/tealume-config/build-deb.sh" /tmp
apt-get install -y --no-install-recommends /tmp/tealume-config_*_all.deb

echo "Tealume: гостевая Ubuntu настроена."
