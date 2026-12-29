# Обзор: что такое Tealume и что уже сделано

## Идея
Tealume — мобильная операционная система на базе Linux для личного
использования (для себя и друзей). Принципы:
- **открытость и свобода** — как у Kali: всё в репозитории, лицензия MIT;
- **user-friendly** — развёртывание одним скриптом, минимум ручной настройки;
- **эстетика Frutiger Aero** — стекло, пузыри, сине-зелёная палитра;
- **два режима сети** — стандартный и через udpn (протокол против DPI),
  переключение тумблером в шторке рядом с Wi-Fi и Bluetooth.

## Откуда мы пришли
1. **arfonOS** — прототип оболочки на Arch Linux ARM в PRoot/Termux
   (LXQt + Openbox + picom + rofi, тема Frutiger Aero). Этот репозиторий
   сохранён как память и развивается параллельно:
   <https://github.com/HCN-27/arfonOS>.
2. **Миграция на Ubuntu ARM** — pacman/makepkg заменены на apt/dpkg,
   вся механика оболочки перенесена без изменений.
3. **Отдельный репозиторий** для нового направления, чтобы не смешивать
   с оригинальной оболочкой.
4. **Переименование в Tealume** — «arfonOS» расшифровывалось как
   *Arch Phone OS*, что больше не соответствует базе. Имя рабочее,
   выбранные ранее кандидаты и проверки — в [NAMING.md](NAMING.md).

## Что уже сделано (этап 1)
- [x] **Debian-упаковка** `tealume-config` (v0.1, преемник `arfonos-config`):
      `debian/control`, `conffiles`, сборка через `build-deb.sh` (`dpkg-deb`).
      Раскладка файлов 1:1 как в старом PKGBUILD.
- [x] **Скрипт развёртывания** `scripts/termux-bootstrap.sh`: ставит Ubuntu ARM
      через `proot-distro`, запускает настройку гостя. Идемпотентен.
- [x] **Настройка гостевой Ubuntu** `scripts/ubuntu-setup.sh`: apt-фиксы для
      proot (запрет старта сервисов, отключение песочницы `_apt`), русская
      локаль, сборка и установка пакета конфигов через apt.
- [x] **Запуск сессии**: `scripts/tealume-start-termux.sh` (Termux-сторона:
      PulseAudio + Termux:X11 + вход в proot) и `scripts/start-tealume.sh`
      (гость: окружение + `dbus-launch lxqt-session`).
- [x] **`configs/lxqt/session.conf`** — фиксация связки LXQt + Openbox
      (`window_manager=openbox`), которой раньше не было в конфигах.
- [x] **XDG-оверлей** — системные конфиги в `/usr/share/tealume/xdg`,
      подключаются через `XDG_CONFIG_DIRS` (`/etc/profile.d/tealume.sh`);
      пользовательские `~/.config` сохраняют приоритет.
- [x] **Документация** на русском (этот набор) и **скелет `design/`**
      с гайдом для дизайнера (Figma → git).
- [x] **Лицензия MIT**, roadmap, README.

## Что проверено, а что нет (честно)
**Проверено** локально на x86_64:
- синтаксис всех скриптов (`bash -n`);
- сборка `.deb`, метаданные, права root/root, раскладка файлов (`dpkg-deb -I/-c`);
- отсутствие остатков старого имени в коде.

**Не проверено** (нужен телефон):
- реальный запуск bootstrap и сессии на arm64 в proot;
- работа Termux:X11 / звука / панели на устройстве.
Если что-то не взлетит — вывод ошибок в issue, починим.

## Структура репозитория
```
tealume/
├── configs/                  # исходники системных конфигов
│   ├── autostart/picom.desktop
│   ├── lxqt/panel.conf       # панель LXQt (низ, 68px, иконки 48)
│   ├── lxqt/session.conf     # window_manager=openbox
│   ├── picom/picom.conf      # xrender: размытие, тени, радиус 12
│   ├── profile.d/tealume.sh  # XDG_CONFIG_DIRS-оверлей
│   └── rofi/aero.rasi        # тема app drawer (стекло, 720px)
├── scripts/
│   ├── termux-bootstrap.sh   # Termux: установка Ubuntu в proot
│   ├── ubuntu-setup.sh       # гость: apt-настройка + установка пакета
│   ├── tealume-start-termux.sh  # Termux: звук + X11 + вход в proot
│   └── start-tealume.sh      # гость: запуск сессии LXQt
├── packages/
│   ├── tealume-config/       # debian-упаковка конфигов (build-deb.sh)
│   ├── tealume-base/         # заготовка: базовый метапакет
│   └── tealume-desktop/      # заготовка: метапакет рабочего стола
├── design/                   # дизайн: tokens/, assets/, specs/ + гайд
├── theme/                    # сюда дизайн превращается в темы
├── shell/                    # задел: шторка, control-center
└── docs/                     # эта документация
```

## Куда читать дальше
- как это работает внутри → [ARCHITECTURE.md](ARCHITECTURE.md);
- как поставить на телефон → [INSTALL.md](INSTALL.md);
- что дальше по плану → [ROADMAP.md](ROADMAP.md).
