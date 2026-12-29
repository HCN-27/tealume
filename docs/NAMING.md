# Нейминг: почему Tealume и что проверяли

## Почему ушли от arfonOS
`arfonOS` = **A**rch **P**hone **OS** (ar-f-on). После перехода на Ubuntu
имя стало вводить в заблуждение. Оригинальный репозиторий
<https://github.com/HCN-27/arfonOS> сохранён как память и развивается
параллельно; новое направление получило отдельный репо и новое имя.

## Текущее имя: Tealume (рабочее)
**teal** (сине-зелёный) + **lume** (свет) — «сине-зелёный свет».
Ничего не значит как готовое слово, но звучит по брифу: море, пузыри,
сине-зелёная палитра Frutiger Aero. Проверка: в нише ОС/софта тёзок нет
(существуют чайный бренд и платья — не наша ниша).

Имя можно сменить: GitHub-репозиторий переименовывается в Settings,
старые URL и git-remote работают через редиректы.

## Критерии выбора
1. Нет collision в нише ОС / Linux / софта (абсолютная уникальность
   недостижима: почти любое благозвучное слово кем-то занято).
2. Нет знаменитого тёзки, который забьёт поиск.
3. Звучание: море/пузыри/сине-зелёный; коротко; читается по-русски и по-английски.

## Фонетический конструктор (для своих вариантов)
- течение воды: **л, р, м, н** + открытые а/о/у (*Lum-, Mar-, Ond-, Vel-*);
- пузыри: **б/п**, удвоения (*Bul-, Bub-, -bb-*);
- пена/прибой: **с, ш, з**;
- корни цвета/моря: *teal, cyan, glauc* (греч. «сине-зелёный»), *nacr*
  (перламутр), *aqua, mar*;
- свет/блики: *-lum-, -lume, -iri-*;
- дружественные окончания *-a, -i, -o*; избегать *-x, -ix, -tek*.

## Проверенные кандидаты (декабрь 2026)
| Кандидат | Вердикт |
|---|---|
| **Tealume** | ✅ Выбран (рабочее имя). В софте чисто |
| **Volya** (Воля) | ✅ Чисто: ни ОС, ни софта. Смысл «свобода» — запасной вариант |
| **Astrolabe** | ✅ ОС нет; красиво (навигация, рифма с pyxis), но длинно; мелкие тулзы-тёзки (CLI у MongoDB) |
| Pixora | ⚠️ ОС нет, но тесно: Pixora Studio (фото-редактор), IT-студии, и главное — `pixora-icons`, тема иконок для Linux (285★) |
| Pyxora | ❌ Pyxora Labs (трейдинг, крипто-скандал), Pyxora Studio, игра |
| Vectis | ⚠️ ОС нет, но в софте тесно: Vectis Mail, Vectis.ai, Vectis Automation; звучит сухо |
| Navis | ❌ Navis — существующий бренд операционных систем (портовые TOS, Kaleris) |
| Uhuru | ❌ UhuruOS (security-дистрибутив) + Uhuru Mobile (мобильная ОС) |
| Glasswing | ❌ Project Glasswing — громкая инициатива Anthropic (с апреля 2026) |
| Lumari | ❌ YC-стартап lumari.ai + группа |
| Ondara | ❌ Grammy-номинированный музыкант (мононим) |
| Aqualume | ❌ Бренд кулеров для воды (aqualume.com) |
| Glauka | ❌ Приложение для майнд-карт (Microsoft Store) |

**Избегать точно:** Aurora (российская ОС «Аврора»), Vela (Xiaomi Vela),
Lumina (существующий DE), Zephyr (RTOS), Meridian/Mer (Sailfish).

Непроверенные заготовки из конструктора: Buluma, Vellara, Nacrea, Azzulis,
Undari, Marelume — если понадобятся, проверять по тем же критериям.

## Что менять в коде при смене имени
- `packages/tealume-config/` → имя каталога, `Package:` в `debian/control`,
  `PKG` в `build-deb.sh`;
- пути `/usr/share/tealume/xdg`, `/etc/profile.d/tealume.sh`
  (в `configs/profile.d/`, `build-deb.sh`, `start-tealume.sh`, `conffiles`);
- имена тем rofi `tealume-aero`, `tealume-drawer` (в `build-deb.sh`, README);
- имена скриптов `start-tealume.sh`, `tealume-start-termux.sh` и ссылки
  на них в `termux-bootstrap.sh` / README;
- `99tealume-proot` в `ubuntu-setup.sh`, bind-пути `/mnt/tealume-src`,
  `/root/tealume`;
- README, docs, Homepage в `debian/control`.
Пакет при переименовании начинает новую версионную линию (как 0.1 сейчас).
