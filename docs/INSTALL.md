# Установка и запуск

## Требования
- Android-телефон (arm64). Целевое устройство проекта — Xiaomi Mi 9 Lite (pyxis).
- **Termux** — ставить с [F-Droid](https://f-droid.org/packages/com.termux/)
  или из GitHub-релизов, **не из Google Play** (там устаревшая версия).
- **Termux:X11** (рекомендуется): APK из
  [релизов](https://github.com/termux/termux-x11/releases) + пакет в Termux:
  ```sh
  pkg install x11-repo
  pkg install termux-x11-nightly
  ```
  Альтернатива — любой VNC-сервер/клиент.
- Свободное место: ~1.5–2 ГБ (rootfs Ubuntu + рабочий стол).
- Интернет для первой установки.

## Где положить репозиторий
Клонируй/распакуй в домашний каталог Termux (`~/tealume`), **не на /sdcard**:
на общей памяти Android нельзя выставлять бит исполнения, скрипты и dpkg
будут работать некорректно.

## Установка (один скрипт)
```sh
cd ~/tealume
bash scripts/termux-bootstrap.sh
```
Что происходит:
1. `pkg update && pkg install proot-distro pulseaudio` (в Termux).
2. `proot-distro install ubuntu` — скачивает и разворачивает Ubuntu ARM
   (если ещё не установлена; повторный запуск этот шаг пропускает).
3. Вход в гостевую Ubuntu и запуск `scripts/ubuntu-setup.sh`:
   - proot-фиксы: `policy-rc.d` (запрет старта сервисов),
     `APT::Sandbox::User "root"` (в proot нет пользователя `_apt`);
   - `apt update`, установка базовых пакетов (dbus-x11, locales,
     breeze-icon-theme, шрифты);
   - генерация русской локали `ru_RU.UTF-8`;
   - сборка `tealume-config_0.1_all.deb` и `apt install ./...` —
     apt сам подтянет рабочий стол: lxqt-panel, lxqt-session, openbox,
     picom, rofi.

Скрипт идемпотентен: повторный запуск обновляет гостевую систему.

## Запуск рабочего стола
```sh
bash scripts/tealume-start-termux.sh
```
Скрипт поднимет PulseAudio и Termux:X11 (если нужно), откроет приложение
Termux:X11 и войдёт в сессию LXQt. Разрешение 720x1600 выставь в настройках
приложения Termux:X11 (Display resolution).

Меню приложений внутри сессии:
```sh
rofi -show drun -theme tealume-aero
```

## Ручная установка пакета конфигов (внутри Ubuntu)
Если Ubuntu в proot уже есть и нужен только пакет конфигов:
```sh
proot-distro login ubuntu
cd /root/tealume/packages/tealume-config   # или путь к репо
bash build-deb.sh
apt install ./tealume-config_*_all.deb
```

## Troubleshooting
| Симптом | Что проверить / сделать |
|---|---|
| Чёрный экран / нет картинки | Открыто ли приложение Termux:X11? Есть ли сокет: `ls $TMPDIR/.X11-unix/`. Перезапусти лаунчер |
| Картинка есть, но мыши/тач нет | В Termux:X11 включи режим тачскрина (Touchscreen as mouse / direct touch) |
| Нет звука | В Termux: `pulseaudio --check`; в госте: `echo $PULSE_SERVER` (должен быть 127.0.0.1). Перезапусти лаунчер |
| `No sandbox user '_apt'` при apt | Уже отключено настройкой `99tealume-proot`; если видишь — запусти `ubuntu-setup.sh` ещё раз |
| Ошибки старта сервисов при apt | Это нормально в proot: `policy-rc.d` блокирует сервисы, на работу конфигов не влияет |
| Английский интерфейс вместо русского | Запускай сессию через `start-tealume.sh` (он читает `/etc/default/locale`); проверь `locale` внутри гостя |
| `proot-distro: command not found` | `pkg install proot-distro` |
| Хочу начать с чистого листа | `proot-distro remove ubuntu` (удалит гостевую систему!), затем bootstrap заново |

## Обновление конфигов
Правки в `configs/` → пересобрать и переустановить пакет:
```sh
bash packages/tealume-config/build-deb.sh /tmp
apt install /tmp/tealume-config_*_all.deb
```
Пользовательские правки в `~/.config` пакет не трогает — они всегда важнее
системных дефолтов (см. [ARCHITECTURE.md](ARCHITECTURE.md)).
