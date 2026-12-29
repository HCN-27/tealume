#!/usr/bin/env bash
# Tealume: сборка .deb с конфигами (замена PKGBUILD для Ubuntu/Debian).
# Запускать внутри Ubuntu (в т.ч. в proot):
#   bash build-deb.sh [каталог-для-deb]
# Установка: apt install ./tealume-config_<версия>_all.deb
set -euo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
CONFIGS="$HERE/../../configs"
OUT_DIR="${1:-$HERE}"

PKG=tealume-config
VERSION="$(sed -n 's/^Version: //p' "$HERE/debian/control")"
ARCH=all

BUILD="$(mktemp -d)"
trap 'rm -rf "$BUILD"' EXIT
ROOT="$BUILD/${PKG}_${VERSION}_${ARCH}"
XDG="$ROOT/usr/share/tealume/xdg"

mkdir -p "$ROOT/DEBIAN"
install -Dm644 "$HERE/debian/control"   "$ROOT/DEBIAN/control"
install -Dm644 "$HERE/debian/conffiles" "$ROOT/DEBIAN/conffiles"

# Темы rofi: /usr/share/rofi/themes — стандартный путь поиска rofi
install -Dm644 "$HERE/drawer.rasi"      "$ROOT/usr/share/rofi/themes/tealume-drawer.rasi"
install -Dm644 "$CONFIGS/rofi/aero.rasi" "$ROOT/usr/share/rofi/themes/tealume-aero.rasi"

# Системные конфиги отдельно от /etc/xdg, чтобы не конфликтовать
# с файлами пакетов picom и lxqt-panel/lxqt-session
install -Dm644 "$CONFIGS/picom/picom.conf"        "$XDG/picom.conf"
install -Dm644 "$CONFIGS/lxqt/panel.conf"         "$XDG/lxqt/panel.conf"
install -Dm644 "$CONFIGS/lxqt/session.conf"       "$XDG/lxqt/session.conf"
install -Dm644 "$CONFIGS/autostart/picom.desktop" "$XDG/autostart/picom.desktop"

# Подключает /usr/share/tealume/xdg в XDG_CONFIG_DIRS
install -Dm644 "$CONFIGS/profile.d/tealume.sh"    "$ROOT/etc/profile.d/tealume.sh"

mkdir -p "$OUT_DIR"
dpkg-deb --root-owner-group --build "$ROOT" "$OUT_DIR/${PKG}_${VERSION}_${ARCH}.deb"
