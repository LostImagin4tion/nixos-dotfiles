# Dotter

[global.toml](global.toml) задаёт пути ссылок. Выбери профиль своей ОС
и выполни команды из корня репозитория без `sudo`.

Перед первым запуском [сохрани локальные настройки VS Code](../vscode/README.md)
и проверь `code --version`. Если `--dry-run` показывает конфликт, сравни файлы
до применения. Dotter может пропустить занятый путь и создать остальные ссылки.

## [macOS](macos.toml)

```sh
dotter -l .dotter/macos.toml --dry-run
dotter -l .dotter/macos.toml
```

## [NixOS](nixos.toml)

```sh
dotter -l .dotter/nixos.toml --dry-run
dotter -l .dotter/nixos.toml
```

После применения [скрипт](post_deploy.sh) проверяет ссылки VS Code и устанавливает
недостающие расширения. Для правок уже связанных файлов достаточно перечитать
конфигурацию в приложении.

## Откат

Перед переносом репозитория сними ссылки. `undeploy` затрагивает весь текущий
кэш Dotter. Для NixOS замени `macos.toml` на `nixos.toml`.

```sh
dotter -l .dotter/macos.toml --dry-run undeploy
dotter -l .dotter/macos.toml undeploy
```
