# Упаковка: пакет tealume-config

## Зачем пакет, а не просто копирование файлов
- apt сам тянет зависимости рабочего стола (lxqt-panel, openbox, picom, rofi);
- файлы принадлежат пакету: обновление и удаление проходят чисто;
- conffiles сохраняют пользовательские правки при обновлении;
- тот же формат переедет в «настоящую» ОС на этапе 2 и в будущий apt-репозиторий.

## Текущая версия
`tealume-config 0.1` — первый релиз под новым именем.
Преемственность: `arfonos-config 0.3` (PKGBUILD, Arch) → `0.4` (первый .deb)
→ `tealume-config 0.1` (ребрендинг, содержимое то же).

## Что ставит пакет
| Исходник в репо | Путь в системе |
|---|---|
| `packages/tealume-config/drawer.rasi` | `/usr/share/rofi/themes/tealume-drawer.rasi` |
| `configs/rofi/aero.rasi` | `/usr/share/rofi/themes/tealume-aero.rasi` |
| `configs/picom/picom.conf` | `/usr/share/tealume/xdg/picom.conf` |
| `configs/lxqt/panel.conf` | `/usr/share/tealume/xdg/lxqt/panel.conf` |
| `configs/lxqt/session.conf` | `/usr/share/tealume/xdg/lxqt/session.conf` |
| `configs/autostart/picom.desktop` | `/usr/share/tealume/xdg/autostart/picom.desktop` |
| `configs/profile.d/tealume.sh` | `/etc/profile.d/tealume.sh` (conffile) |

Зависимости (`debian/control`):
- **Depends:** lxqt-panel, lxqt-session, openbox, picom, rofi
- **Recommends:** breeze-icon-theme (иконки в теме aero), dbus-x11

## Сборка
```sh
bash packages/tealume-config/build-deb.sh [каталог-для-deb]
```
Скрипт собирает дерево пакета во временном каталоге и вызывает
`dpkg-deb --root-owner-group --build` (файлы получают владельца root/root).
Без аргумента .deb кладётся рядом со скриптом, с аргументом — в указанный каталог.

Установка:
```sh
apt install ./tealume-config_0.1_all.deb
```

## Версионирование
Версия берётся из поля `Version:` в `packages/tealume-config/debian/control`
(единственный источник правды). При изменениях конфигов подними версию и
пересобери пакет.

## Почему dpkg-deb, а не debhelper/dpkg-buildpackage
Сознательное упрощение: сборка работает в proot без тулчейна и debhelper,
скрипт прозрачен и читается за минуту. Когда появится apt-репозиторий и CI,
можно перейти на полноценный исходный пакет (`debian/rules` + debhelper) —
раскладка файлов уже совместима.

## Заготовки будущих пакетов
- `packages/tealume-base/` — базовый метапакет (ядро системы, утилиты);
- `packages/tealume-desktop/` — метапакет рабочего стола (приложения по умолчанию).
Пока пустые (`.gitkeep`), наполняются по мере roadmap.
