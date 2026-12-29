# Tealume

Мобильная Linux-ОС на базе Ubuntu ARM (PRoot/Termux) в стиле Frutiger Aero.
Цель — полноценная замена Android: открытая и свободная, но user-friendly.

**Tealume** = *teal* (сине-зелёный) + *lume* (свет) — «сине-зелёный свет».
Имя рабочее: репозиторий на GitHub можно переименовать в любой момент
(старые ссылки продолжат работать через редиректы).

Проект вырос из [arfonOS](https://github.com/HCN-27/arfonOS) — оболочки на
Arch Linux ARM, которая остаётся как память и развивается параллельно.

## Компоненты
- **DE:** LXQt + Openbox (`lxqt-session`, WM задаётся в `session.conf`)
- **App Drawer:** Rofi (тема `aero.rasi`)
- **Compositor:** Picom (xrender: тени, размытие, скругления)
- **Разрешение:** 720x1600 (Portrait)

## Быстрый старт (Termux)
```sh
bash scripts/termux-bootstrap.sh      # установка Ubuntu ARM + пакета конфигов
bash scripts/tealume-start-termux.sh  # запуск рабочего стола
```
Для графики нужен X-сервер: [Termux:X11](https://github.com/termux/termux-x11)
(`pkg install x11-repo && pkg install termux-x11-nightly` + APK) или VNC.
Подробности и решение проблем — [docs/INSTALL.md](docs/INSTALL.md).

## Документация (на русском)
| Документ | О чём |
|---|---|
| [docs/OVERVIEW.md](docs/OVERVIEW.md) | Что такое Tealume и что уже сделано |
| [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) | Как всё устроено: слои, XDG-оверлей, запуск сессии |
| [docs/INSTALL.md](docs/INSTALL.md) | Установка, запуск, troubleshooting |
| [docs/PACKAGING.md](docs/PACKAGING.md) | Debian-пакет tealume-config: сборка и содержимое |
| [docs/ROADMAP.md](docs/ROADMAP.md) | План развития: шторка, режимы сети, своё железо |
| [docs/NAMING.md](docs/NAMING.md) | История выбора имени и проверки кандидатов |
| [design/README.md](design/README.md) | Гайд для дизайнера: Figma → git |

## Структура
```
configs/    # конфиги системы (rofi, picom, LXQt, profile.d, autostart)
scripts/    # развёртывание и запуск
packages/   # debian-упаковка (tealume-config; заготовки base/desktop)
design/     # дизайн-исходники: токены, ассеты, макеты (Figma → git)
theme/      # сюда дизайн превращается в темы
docs/       # документация
shell/      # задел под будущую оболочку (шторка, control-center)
```

## Лицензия
MIT — см. [LICENSE](LICENSE).
