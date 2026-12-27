# NixOS и macOS

[Nix](nix/README.md) устанавливает систему и пакеты. [Dotter](.dotter/README.md) связывает
настройки в домашнем каталоге с файлами этого репозитория. Команды выполняй из корня.

## Сборка и применение

| Профиль | Проверить без активации | Применить систему | Применить настройки |
| --- | --- | --- | --- |
| [Личный Mac](nix/hosts/mac/README.md) | `./nix/switch.sh mac build` | `./nix/switch.sh mac` | `dotter -l .dotter/mac.toml` |
| [Рабочий Mac](nix/hosts/mac-work/README.md) | `./nix/switch.sh mac-work build` | `./nix/switch.sh mac-work` | `dotter -l .dotter/mac-work.toml` |
| [NixOS](nix/hosts/nixos/README.md) | `./nix/switch.sh nixos build --no-link` | `./nix/switch.sh nixos` | `dotter -l .dotter/nixos.toml` |

Если на рабочем Mac подключён приватный flake, применяй его вместо `mac-work`.
Для первой активации открой инструкцию своей машины.
Для обновления пакетов и отката см. [инструкцию Nix](nix/README.md#обновление-и-откат).

## Где что лежит

Имена профилей `mac`, `mac-work` и `nixos` одинаковы в Nix, Dotter и названиях файлов.
Общее хранится один раз, рядом лежат только отличия машины.

| Что изменить | Общее | Отличия машины |
| --- | --- | --- |
| Система и пакеты | [nix/modules](nix/modules/) | [nix/hosts](nix/hosts/), по каталогу на машину |
| Настройки приложения | `<приложение>/<файл>` | Файл с именем профиля, например [fish/mac.fish](fish/mac.fish) |
| Какие настройки подключить | [global.toml](.dotter/global.toml) | `.dotter/<профиль>.toml` |

- [VS Code](vscode/README.md) · [Ghostty](ghostty/README.md) · [Fish](fish/README.md) · [Starship](starship/README.md)
- [Hyprland и клавиатура](hypr/README.md) · [Waybar](waybar/README.md) · [Rofi](rofi/README.md) · [Wlogout](wlogout/README.md) · [Wofi](wofi/README.md)
- [JupyterHub и CUDA](nix/hosts/nixos/README.md#jupyterhub) · [Проверки на рабочей станции](nix/hosts/nixos/AUDIT.md)

## Правки

Добавляй новые модули в Git перед сборкой flake. В списках длиннее трёх
элементов пиши каждый с новой строки. Длинные лямбды и объекты разбивай
на строки, в TOML используй отдельные таблицы.
