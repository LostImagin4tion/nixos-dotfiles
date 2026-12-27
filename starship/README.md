# Starship

[starship.toml](starship.toml) общий для всех машин. Для изменения состава
приглашения правь `format`, для цветов — `palettes.catppuccin_mocha`.
Подключение к Fish находится в [common.fish](../fish/common.fish) для Mac
и в [programs.nix](../nix/modules/nixos/programs.nix) для NixOS.

Ветки Git и Arc показаны в одном стиле. Модуль `custom.arc_branch` работает
только на macOS. Он определяет точку монтирования через `df` и читает ветку
из `.arc/HEAD`. Вне Arc этот блок скрыт.
