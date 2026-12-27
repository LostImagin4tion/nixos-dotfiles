# Starship

[starship.toml](starship.toml) общий для всех машин. Для изменения состава
приглашения правь `format`, для цветов — `palettes.catppuccin_mocha`.
Инициализация Fish находится в [common.fish](../fish/common.fish) для Mac
и в [модуле NixOS](../nix/nixos/modules/programs.nix).

Ветки Git и Arc показаны в одном стиле. Модуль `custom.arc_branch` работает
только на macOS. Он определяет точку монтирования через `df` и читает ветку
из `.arc/HEAD`. Вне Arc этот блок скрыт.
