# NixOS и macOS

[Nix](nix/README.md) устанавливает систему и пакеты. [Dotter](.dotter/README.md) связывает
настройки в домашнем каталоге с файлами этого репозитория. Команды выполняй из корня.

## Сборка и применение

| Профиль | Проверить без активации | Применить |
| --- | --- | --- |
| [macOS на Apple Silicon](nix/darwin/README.md) · `mac` | `./nix/darwin/switch.sh build` | `./nix/darwin/switch.sh` |
| [NixOS](nix/nixos/README.md) · `nixos-lostimagination` | `./nix/nixos/switch.sh build --no-link` | `./nix/nixos/switch.sh` |

На новом Mac сначала [импортируй Xcode и установи nix-darwin](nix/darwin/README.md).
После первой активации [подключи профиль Dotter](.dotter/README.md).
Для обновления пакетов и отката см. [инструкцию Nix](nix/README.md#обновление-и-откат).

## Настройки

- [VS Code](vscode/README.md) · [Ghostty](ghostty/README.md) · [Fish](fish/README.md) · [Starship](starship/README.md)
- [Hyprland и клавиатура](hypr/README.md) · [Waybar](waybar/README.md) · [Rofi](rofi/README.md) · [Wlogout](wlogout/README.md) · [Wofi](wofi/README.md)
- [JupyterHub и CUDA](nix/nixos/README.md#jupyterhub) · [Проверки на рабочей станции](nix/nixos/AUDIT.md)

## Правки

Добавляй новые модули в Git перед сборкой flake. В списках длиннее трёх
элементов пиши каждый с новой строки. Длинные лямбды и объекты разбивай
на строки, в TOML используй отдельные таблицы.
